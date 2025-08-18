
                         --HANDLING JSON DATA--

CREATE TABLE jsonh (
  serial_number INT NOT NULL PRIMARY KEY,
  name VARCHAR(300),
  important_data JSONB
);

INSERT INTO jsonh (serial_number, name, important_data) VALUES
  (1, 'karthi', '{"id":"karthi", "mail":"karthikeyan@mail.com", "phoneNo":"6374837293"}'),
  (2, 'sujatha', '{"id":"sujatha", "mail":"suji@mail.com", "phoneNo":"63123483793"}');
SELECT * FROM jsonh; 
SELECT
  name,
  important_data->>'mail' AS email,
  important_data->>'phoneNo' AS phone
FROM jsonh WHERE serial_number = 2;
UPDATE jsonh set important_data = jsonb_set(important_data, '{mail}','"harrypotter@mail.com"') 
WHERE serial_number = 1; 
SELECT important_data->>'mail' FROM jsonh;
SELECT * FROM jsonh ORDER BY serial_number;