SELECT publisher, nb_games
FROM steam_db.top_publishers
ORDER BY nb_games DESC
LIMIT 20;

SELECT release_year, releases
FROM steam_db.releases_by_year
WHERE release_year IS NOT NULL
ORDER BY release_year ASC;

SELECT price_bin, nb_games, price_bin_order
FROM steam_db.price_binned_ordered
ORDER BY price_bin_order ASC;

SELECT name, positive_reviews
FROM steam_db.best_positive_games
ORDER BY positive_reviews DESC
LIMIT 20;

SELECT name, positive_ratio
FROM steam_db.best_positive_ratio
ORDER BY positive_ratio DESC
LIMIT 20;

SELECT language, nb_games
FROM steam_db.most_rep_languages
ORDER BY nb_games DESC
LIMIT 20;

SELECT age_cat, nb_games
FROM steam_db.age_distribution
ORDER BY CASE age_cat
  WHEN '0–6 ans' THEN 1
  WHEN '7–11 ans' THEN 2
  WHEN '12–15 ans' THEN 3
  WHEN '16 ans et plus' THEN 4
  ELSE 5
END;

SELECT genre, nb_games
FROM steam_db.most_rep_genres
ORDER BY nb_games DESC
LIMIT 20;

SELECT genre, total_positive, total_negative,
       (total_positive / (total_positive + total_negative)) AS positive_ratio
FROM steam_db.genre_reviews
WHERE (total_positive + total_negative) >= 5000
ORDER BY positive_ratio DESC
LIMIT 20;

SELECT genre, price_total
FROM steam_db.most_lucrative_genres
ORDER BY price_total DESC
LIMIT 20;