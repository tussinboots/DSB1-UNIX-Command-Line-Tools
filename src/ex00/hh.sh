#!/bin/bash

curl -s -f "https://api.hh.ru/vacancies?text=data+scientist&per_page=20" | jq > hh.json
