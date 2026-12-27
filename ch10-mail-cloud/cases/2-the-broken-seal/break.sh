on partner 'mkdir -p mail && /opt/write-mail mail/last-week.eml 192.0.2.44 "Your order" june && /opt/write-mail mail/today.eml 192.0.2.44 "Your next order" december &&
	/opt/write-mail mail/fake.eml 203.0.113.66 "Your order" june && sed -i "s/^Subject: .*/Subject: Please pay to our new account\r/" mail/fake.eml'
