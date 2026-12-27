real=203.0.113.$(($(head -c 2 /dev/urandom | od -An -tu2) % 200 + 20))
echo "$real" >.answer
on pc "mkdir -p mail
cat >mail/november.eml <<'END'
Received: from mail.brighttea.example (mail.brighttea.example [198.51.100.7])
 by mail.cornershop.example; Tue, 24 Nov 2026 09:12:44 +0000
Authentication-Results: mail.cornershop.example; spf=pass smtp.mailfrom=brighttea.example
From: Bright Tea <accounts@brighttea.example>
To: finance@cornershop.example
Subject: Invoice for November
Date: Tue, 24 Nov 2026 09:12:40 +0000

Hello Sam,

The invoice for November is \$8,150. Please use our account ending in 4471.
Thank you, and see you next month.

Joan, Bright Tea
END
cat >mail/today.eml <<'END'
Received: from mail.brighttea.example (unknown [$real])
 by mail.cornershop.example; Sun, 27 Dec 2026 08:03:19 +0000
Received: from office.brighttea.example (office.brighttea.example [198.51.100.7])
 by mail.brighttea.example; Sun, 27 Dec 2026 08:03:11 +0000
Authentication-Results: mail.cornershop.example; spf=fail smtp.mailfrom=brighttea.example
From: Bright Tea <accounts@brighttea.example>
Reply-To: Bright Tea <accounts@bright-tea.example>
To: finance@cornershop.example
Subject: URGENT: new bank account
Date: Sun, 27 Dec 2026 08:03:09 +0000

Hello Sam,

We changed banks. The invoice for December is \$8,400. Please pay it today to our
new account ending in 9026, or we have to stop the delivery.
I am in meetings all day, so please answer by mail only.

Joan, Bright Tea
END"
