# The update that was changed

sections: 3.3
objectives: 1.4 Hashing; 1.4 Digital signatures
new exam: 1.3, 2.5

## Complaint

Three websites offer the same update: north, south and west. One download was damaged on the way. Another was changed on purpose, by somebody who hoped you wouldn't notice. The vendor's public key is in `vendor.pub`.

## Your job

1. Go to the client, in this window. The line will then start with `client:~#`: `./lab.sh shell client`
2. Look at what each site offers. The sites are in `updates`. `ls` shows what is in a folder, and `*` means all of them. Each site has the update, its checksum in `SHA256SUMS`, and the vendor's signature of that checksum in `SHA256SUMS.sig`: `ls updates/*`
3. Compare the update of each site with its checksum. First go into the site's folder with `cd`. They are in `~/updates`, and are called north, south and west, in place of SITE. There, `sha256sum -c` makes the update's fingerprint again, and compares it with the one in the file that you name, `SHA256SUMS`: `cd ~/updates/SITE && sha256sum -c SHA256SUMS`
4. Find out if the checksum itself comes from the vendor, in each folder. `openssl dgst -sha256` checks a signature. After `-verify` comes the vendor's public key, `~/vendor.pub`. After `-signature` comes the signature, and last the file that was signed. `Verified OK` means that it is real: `openssl dgst -sha256 -verify ~/vendor.pub -signature SHA256SUMS.sig SHA256SUMS`
5. Which site was changed on purpose? Type `exit`, so you are back on your own computer. Then give your answer, with north, south or west in place of SITE: `./lab.sh check SITE`

## Hints

1. Task 3: `OK` means that the update fits its checksum. But somebody who changes an update can make a new checksum too, so this isn't enough.
2. Task 5: At one site, the update doesn't match its checksum. Is that damage, or somebody who hoped you wouldn't notice?
3. Task 5: Whoever changes a file on purpose also writes a new checksum. But nobody can make the vendor's signature without the vendor's private key.

## Afterwards

A hash proves that a file matches its checksum. It doesn't prove who wrote the checksum. The attacker changed the file **and** the checksum, so the hash was fine. The signature wasn't, because that takes the vendor's private key.

**In a real job:** a checksum on the same page as the download only catches accidents. Look for a signature, and get the public key from somewhere else.

**On the exam:** hashing gives **integrity**. A digital signature gives integrity, **authentication** and **non-repudiation**: the signer can't say later "that wasn't me".

## Ways

### One site at a time

When you want to know what is wrong at each site, also at the damaged one.

- On **client**, compare the update with its checksum, with north, south or west in place of SITE: `cd ~/updates/SITE && sha256sum -c SHA256SUMS`
- Check who made that checksum: `openssl dgst -sha256 -verify ~/vendor.pub -signature SHA256SUMS.sig SHA256SUMS`

### All signatures at once

The fastest one. Only the signature can answer this question, so you can leave out the rest.

- On **client**, see which checksum isn't the vendor's: `cd ~/updates; for site in *; do echo "$site: $(openssl dgst -sha256 -verify ~/vendor.pub -signature $site/SHA256SUMS.sig $site/SHA256SUMS 2>/dev/null)"; done`

### Compare the sites with each other

When there is no signature. One list differs from the other two. This only works while most sites are still good, so it is a hint and not a proof.

- On **client**, make a fingerprint of the three lists: `sha256sum ~/updates/*/SHA256SUMS`
