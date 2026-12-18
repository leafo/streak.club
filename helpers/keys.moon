rand = require "openssl.rand"

-- A-Z, a-z, 0-9
ALPHABET = { string.byte "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789", 1, -1 }

generate_key = (length) ->
  string.char unpack [ ALPHABET[1 + rand.uniform #ALPHABET] for i=1,length ]

{ :generate_key }
