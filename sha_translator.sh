#!/bin/bash

cat passwords.txt | while  read ligne ; do
  sha=$(echo $ligne | sha256sum)
  echo "$ligne : $sha" >> results.txt
done