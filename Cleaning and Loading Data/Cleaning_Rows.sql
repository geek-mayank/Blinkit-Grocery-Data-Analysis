SELECT * FROM blinkit

SELECT count(*) from blinkit

UPDATE blinkit
  set item_fat_content =
    case
        when item_fat_content in ('LF', 'low fat') then 'Low Fat'
        when item_fat_content = 'reg' then 'Regular'
        else item_fat_content
    end

