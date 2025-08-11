SELECT "travel" FROM posts;
-- When looking at the table, you can see that every user has a post about travel, with 50 out of 50 users having one. I used to look for the keyword travel 

SELECT username, created_at FROM users
WHERE created_at BETWEEN '2023-04-01'
 and '2023-04-31'
--  So, I had to decide which columns to look through, specifically the username and created_at. You also need to specify those columns in the users table, then filter using where and between. This gives us four users we created during that time frame. 

SELECT user_id, COUNT(*) as total_comments From comments
GROUP By user_id
order BY COUNT(*) DESC
-- I wanted to review the column user ID and then count the total comments from the comments table. Next, I grouped them by user ID to verify who had the most comments. Then, I sorted or filtered the list by total comments in descending order, so the top entries had the most comments.

SELECT * FROM users
WHERE username LIKE '%er'
order by username
-- So, I am selecting all from the users table and filtering within the username column to exclude anything that starts with "type" or "varchar", but must end with "ER". We have two users 

SELECT post_id, COUNT(*) as total_comments From comments
GROUP By post_id
order BY COUNT(*) DESC
-- Instead of selecting the user ID, we are looking at the post ID to find the post with the most comments. We count all comments as total, picking them from the comments table. We group the posts by date and then sort them by count in descending order. Typically, this would show the highest to lowest order, but in this case, all the posts have five comments.

SELECT user_id, COUNT(*) as total_posts from posts
GROUP by user_id
-- We're looking for the number of IDs that have posted comments. To do this, we need to count all IDs from the total posts in the post table, and then group them by user ID. It's easy to sort through 50, as we know all 50 users have posted. We can also look at how many posts they've posted themselves; they all have one.

SELECT follower_id, COUNT(*) as total_followers From following
GROUP by followed_id
-- So, we want to look at the follower ID count overall and then make our compare column total followers pull it from the following table. Then, we'll group it by the followed ID, so we know how many individual followers that ID has.

SELECT username, created_at FROM users
WHERE created_at BETWEEN '2023-02-01'
 and '2023-02-28' and username like '%john%'
-- We were looking for usernames created in February 2023. To do this, we used a created-at filter to exclude February, and then searched for usernames containing "John" in either the varchar before or the varchar after Position. We want anything that contains John; everything works. Still, there are no usernames that include John that were created in February. I know this because I made a separate query looking for John and had a population.

SELECT username, created_at FROM users
WHERE created_at BETWEEN '2023-03-01'
and '2023-03-31' and username like '%mar%'
-- So, we want to find the username by looking for the date it was created. We sort through the users table, enter the desired date (March), and then use the username to search for "varchar" before and after. This ensures that any usernames containing "MAR" are populated, even though no usernames were created at that time.

SELECT post_id, COUNT(*) as total_reactions from reactions
GROUP by post_id
order BY total_reactions DESC
-- So we need to make sure we select the post ID and then count all of them as the total reactions from the reaction table then we group it by post ID and order it by the total responses if there were a higher number than the rest I also include descending that way I can look at the highest number right off the top. Still, everything remains the same in this scenario.