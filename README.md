# data_extract

- Create python env. with the name .venv
`python -m venv .venv`

``` python 
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
python scripts/data_extract.py

print("Hello World")

python scripts/query.py "SELECT table_schema, table_name, table_type FROM information_schema.tables WHERE table_schema LIKE '%staging%' ORDER BY table_name;" show viwe

cd .. สลับไปเป็นของตัวเอง
cd name สลับไปเป็นของเพื่อน

```
