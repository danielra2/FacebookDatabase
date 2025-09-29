use ig_clone;
-- 1. Afișează toți utilizatorii din baza de date.

SELECT * FROM ig_clone.users;

-- 8.  Numără câte like-uri are poza cu ID-ul 1.

SELECT COUNT(*) as total_likeuri
FROM ig_clone.likes
WHERE photo_id=1;

-- 10. Găsește toate pozele care au primit comentarii.
SELECT DISTINCT p.*
FROM ig_clone.photos p
JOIN ig_clone.comments c ON p.id=c.photo_id;

-- 6. Găsește toate comentariile care conțin cuvântul "amazing".

SELECT * FROM ig_clone.comments
WHERE comment_text LIKE '%amazing%';

-- 14. Numără câte comentarii există în total în baza de date.

SELECT COUNT(c.id) AS numarul_total_de_comentarii
FROM ig_clone.comments c;

-- 15. Afișează ultimele 10 comentarii postate.

SELECT * FROM ig_clone.comments
ORDER BY created_at DESC
LIMIT 10;

-- 16. Afișează username-ul și numărul de poze pentru fiecare utilizator.

SELECT
    u.username,
    COUNT(p.id) AS photo_count
FROM ig_clone.users AS u
LEFT JOIN ig_clone.photos p ON u.id = p.user_id
GROUP BY
    u.id
ORDER BY
    photo_count DESC;


-- 17.  Găsește pozele cu cele mai multe like-uri.
SELECT p.*,COUNT(l.user_id) AS like_count
FROM ig_clone.photos p
JOIN ig_clone.likes l ON p.id=l.photo_id
GROUP BY p.id
ORDER BY
    like_count DESC
LIMIT 1;

-- 18. Afișează utilizatorii care nu au postat nicio poză.

SELECT u.*
FROM ig_clone.users u
JOIN ig_clone.photos p
ON u.id=p.user_id
WHERE p.user_id IS NULL ;

-- 19. Gaseste toate comentariile cu username-ul autorului

SELECT
    c.id AS comment_id,
    c.comment_text,
    u.username
FROM ig_clone.comments c
    JOIN ig_clone.users u ON c.user_id = u.id;


--  20. Afișează tag-urile cele mai populare (folosite pe cele mai multe poze).

SELECT
    t.tag_name,
    COUNT(pt.photo_id) AS tag_count
FROM ig_clone.tags t
         JOIN ig_clone.photo_tags pt ON t.id = pt.tag_id
GROUP BY
    t.id
ORDER BY
    tag_count DESC
LIMIT 10;

-- 21. Găsește utilizatorii care se urmăresc reciproc.


-- 22. Afiseaza pozele cu numarul de comentarii si autorul lor
SELECT
    p.image_url,
    u.username,
    COUNT(c.id) AS comment_count
FROM ig_clone.photos AS p
         JOIN ig_clone.users u ON p.user_id = u.id
         JOIN ig_clone.comments c ON p.id = c.photo_id
GROUP BY
    p.id,
    u.username;

-- 23. Userii care au dat like la pozele lor

SELECT
    p.user_id,
    u.username
FROM ig_clone.photos p
JOIN ig_clone.likes l ON p.id = l.photo_id
JOIN ig_clone.users u ON l.user_id = u.id

WHERE
    p.user_id = l.user_id

GROUP BY
    p.user_id, u.username;

-- 24. Afișează pozele care nu au primit niciun like.

SELECT p.*
FROM ig_clone.photos p
JOIN ig_clone.likes l ON p.id=l.photo_id
WHERE l.photo_id is null ;

-- 25. Găsește utilizatorul cu cei mai multi urmăritori.

SELECT u.username,COUNT(f.follower_id) AS numar_urmaritori
from ig_clone.users u
JOIN ig_clone.follows f ON u.id = f.follower_id
GROUP BY u.username
ORDER BY  numar_urmaritori DESC
LIMIT 1;

-- 26.Afișează pozele care au mai mult de 5 like-uri.

SELECT
    p.id,
    COUNT(l.photo_id) AS like_count
FROM ig_clone.photos p
         JOIN ig_clone.likes l ON p.id = l.photo_id
GROUP BY
    p.id
HAVING
    COUNT(l.photo_id) > 5;
-- 27. Utilizatorii care au lasat comentarii
SELECT
    DISTINCT u.username
FROM ig_clone.users u
         JOIN ig_clone.comments c ON u.id = c.user_id
         JOIN ig_clone.photos p ON c.photo_id = p.id
WHERE
    c.user_id = p.user_id;

-- 28.Afișează tag-urile care nu sunt folosite pe nicio poză.
SELECT
    t.id,
    t.tag_name
FROM ig_clone.tags t
          JOIN ig_clone.photo_tags pt ON t.id = pt.tag_id
WHERE
    pt.tag_id IS NULL;


-- 29. Găsește utilizatorii care urmăresc cel puțin 3 persoane.

SELECT f.follower_id,u.username,COUNT(f.followee_id)
FROM ig_clone.follows f
JOIN ig_clone.users u ON f.follower_id=u.id
GROUP BY f.follower_id
HAVING COUNT(f.followee_id)>3;

-- 34.Afișează utilizatorii care au dat like la toate pozele unui anumit utilizator.
SELECT u.username
FROM ig_clone.users u
JOIN ig_clone.likes l ON u.id=l.user_id
JOIN ig_clone.photos p on l.photo_id = p.id
WHERE p.user_id='1'
GROUP BY u.username;
















