# The update that was changed

sections: 3.3
objectives: 1.4 Hashing; 1.4 Digital signatures
new exam: 1.3, 2.5

## Complaint

Three websites offer the same update: north, south and west. One download was damaged on the way. Another was changed on purpose, by somebody who hoped you wouldn't notice. The vendor's public key is in `vendor.pub`.

## Your job

1. Go to the client, in this window. The line will then start with `client:~#`: `./lab.sh shell client`
2. Look at what each site offers: the update, its checksum in `SHA256SUMS`, and the vendor's signature of that checksum in `SHA256SUMS.sig`: `ls updates/*`
3. Check all three sites: does the update match its checksum, and does the checksum match the vendor's signature?
4. Which site was changed on purpose? Type `exit`, so you are back on your own computer. Then give your answer, with north, south or west in place of SITE: `./lab.sh check SITE`

## Hints

1. Check a hash from inside a folder: `cd updates/north && sha256sum -c SHA256SUMS`
2. One site fails that check. That is damage: whoever changes a file on purpose also writes a new checksum.
3. Check the signature too: `openssl dgst -sha256 -verify ~/vendor.pub -signature SHA256SUMS.sig SHA256SUMS`

## Afterwards

A hash proves that a file matches its checksum. It doesn't prove who wrote the checksum. The attacker changed the file **and** the checksum, so the hash was fine. The signature wasn't, because that takes the vendor's private key.

**In a real job:** a checksum on the same page as the download only catches accidents. Look for a signature, and get the public key from somewhere else.

**On the exam:** hashing gives **integrity**. A digital signature gives integrity, **authentication** and **non-repudiation**: the signer can't say later "that wasn't me".
