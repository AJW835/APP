const express = require("express");
const path = require("path");
const db = require("./db");

const app = express();
const PORT = 3000;

app.set("view engine", "ejs");
app.set("views", path.join(__dirname, "views"));

app.use(express.urlencoded({ extended: true }));
app.use(express.json());
app.use(express.static(path.join(__dirname, "public")));
app.use("/partials", express.static(path.join(__dirname, "views", "partials")));

app.get("/", async (req, res) => {
  try {
    const [products] = await db.query(
      "SELECT * FROM products ORDER BY id DESC"
    );

    const minorProducts = products.filter((item) => item.is_minor === 1);

    const [reviews] = await db.query(`
      SELECT 
        r.*, 
        p.brand, 
        p.name AS product_name, 
        p.category, 
        p.sub_type
      FROM reviews r
      JOIN products p ON r.product_id = p.id
      ORDER BY r.id DESC
    `);

    const [rawTips] = await db.query("SELECT * FROM tips ORDER BY id ASC");
    const tips = rawTips.map((tip) => ({
      ...tip,
      checklistItems: tip.checklist
        ? tip.checklist.split("\n").filter((line) => line.trim() !== "")
        : [],
    }));

    const [notices] = await db.query(
      "SELECT * FROM notices ORDER BY created_at DESC"
    );

    const brandSet = new Set(products.map((p) => p.brand.toUpperCase()));
    const totalUsers = products.reduce(
      (sum, p) => sum + (Number(p.user_count) || 0),
      0
    );

    const stats = {
      productCount: products.length,
      userCount: totalUsers,
      reviewCount: reviews.length,
      brandCount: brandSet.size,
      tipCount: tips.length,
    };

    const activeTab = req.query.tab || "home";

    res.render("index", {
      products,
      minorProducts,
      reviews,
      tips,
      notices,
      stats,
      activeTab,
    });
  } catch (err) {
    console.error("메인 데이터 조회 오류:", err);
    res.status(500).send("데이터베이스 조회 중 오류가 발생했습니다.");
  }
});

app.post("/add", async (req, res) => {
  const {
    category,
    sub_type,
    brand,
    name,
    price,
    is_minor,
    minor_issue,
    author,
    usage_period,
    pros,
    cons,
  } = req.body;

  const isMinorFlag = is_minor === "1" || is_minor === "on" ? 1 : 0;

  try {
    const [productResult] = await db.query(
      `INSERT INTO products 
       (category, sub_type, brand, name, price, is_minor, minor_issue, user_count) 
       VALUES (?, ?, ?, ?, ?, ?, ?, 1)`,
      [
        category || "마우스",
        sub_type || "게이밍",
        brand.trim().toUpperCase(),
        name.trim(),
        price ? price.trim() : null,
        isMinorFlag,
        isMinorFlag && minor_issue ? minor_issue.trim() : null,
      ]
    );

    const insertedProductId = productResult.insertId;

    if ((pros && pros.trim()) || (cons && cons.trim())) {
      await db.query(
        `INSERT INTO reviews (product_id, author, usage_period, pros, cons) 
         VALUES (?, ?, ?, ?, ?)`,
        [
          insertedProductId,
          author && author.trim() ? author.trim() : "익명사용자",
          usage_period || "1~3개월",
          pros ? pros.trim() : "특별한 장점 미기재",
          cons ? cons.trim() : "특별한 단점 미기재",
        ]
      );
    }

    res.redirect("/?tab=products");
  } catch (err) {
    console.error("제품/리뷰 등록 오류:", err);
    res.status(500).send("데이터 저장 중 오류가 발생했습니다.");
  }
});

app.post("/reviews", async (req, res) => {
  const { product_id, author, usage_period, pros, cons } = req.body;

  try {
    await db.query(
      `INSERT INTO reviews (product_id, author, usage_period, pros, cons) 
       VALUES (?, ?, ?, ?, ?)`,
      [
        product_id,
        author && author.trim() ? author.trim() : "익명사용자",
        usage_period || "1~3개월",
        pros.trim(),
        cons.trim(),
      ]
    );

    await db.query(
      "UPDATE products SET user_count = user_count + 1 WHERE id = ?",
      [product_id]
    );

    res.redirect("/?tab=reviews");
  } catch (err) {
    console.error("리뷰 추가 오류:", err);
    res.status(500).send("리뷰 등록 중 오류가 발생했습니다.");
  }
});

app.post("/tips", async (req, res) => {
  const { category, badge_label, cost_label, title, description, checklist } =
    req.body;

  try {
    await db.query(
      `INSERT INTO tips (category, badge_label, cost_label, title, description, checklist) 
       VALUES (?, ?, ?, ?, ?, ?)`,
      [
        category || "커스텀 키보드",
        badge_label || `${category} · 관리 팁`,
        cost_label || "실사용 노하우",
        title.trim(),
        description.trim(),
        checklist.trim(),
      ]
    );

    res.redirect("/?tab=tips");
  } catch (err) {
    console.error("관리 팁 등록 오류:", err);
    res.status(500).send("팁 등록 중 오류가 발생했습니다.");
  }
});

app.post("/reviews/delete/:id", async (req, res) => {
  try {
    await db.query("DELETE FROM reviews WHERE id = ?", [req.params.id]);
    res.redirect("/?tab=reviews");
  } catch (err) {
    console.error("리뷰 삭제 오류:", err);
    res.status(500).send("삭제 중 오류가 발생했습니다.");
  }
});

app.listen(PORT, "0.0.0.0", () => {
  console.log(`Server running on http://0.0.0.0:${PORT}`);
});
