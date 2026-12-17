Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797556287;
	b=n+HcMy2pd4y0UXSr8HW9Oxe8SXnq3oO71wo+SUx+0E36edybMQ8kDfuBpvuXCejGOIjT
	 xxhIFHRTpL0Jqa0+pHUV4rJEEFbewnRm+iCZGtKD5fvWeTD/vwZVylDmnyp0P+dy3H/YG
	 ntuQknXdd0ZJJxqjJP/QkZU+ve4SbJr3DIDPm2PJqH3ZFNflA3SAex6rTDkkB8rzFPZ6Q
	 Qb77EZjEZuClN/O3szWF5jqwhdI0OVgIGZ5pcBcsFFyXxqsCTVCgfSjXRTFMZrBucxEAU
	 HxgtWmlKK1kFyFwswBf0Tmf2GsVn+V/LlumKEzHcJ7KVs8bs+O35Xj30NgxM9eSKPlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556287;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Content-Description:Subject:To:
	 From:Date:Reply-To:Received-SPF:Message-ID;
	bh=9KILvqK6XJF5xucuhD92db1AqCdzrVwjNDtRw4khbjE=;
	b=wkCJRL7wg/sx+3Ynvep0ky+6t5D2fL1CIQ8u9RU/psIq/5OIJ6cMb+2Vq/MMOV4TQG4O
	 +mcqD5ocQrDZvzCcZzkeGttcXFYxWDkarCtNYUHGcjtDQT0NHELYm4WOxsmJq91jGGstm
	 bnCsqVY+O1v/hXdssUxzjxgUgYU19lWogbhWyjOXQ6En5Vmqpwt54tNrsTisd34xYfKYK
	 HTkx2fcZcM0q9H2YZQjCPoIqLeUpPcJ5u/rgQSXswikenPIw3ZYPa1QnBiG2NhUSbaJ3v
	 RHAQ55WfEeJejmkSU+sMu0EbbPU/rzwIDyLPNDfyKMLnodgAj/vMcDpIuy5z9e6IPDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 380AB606A6A4
	for <soc@lists.linux.dev>; Fri, 18 Dec 2026 01:11:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix)
	id 266CB1F000DB; Fri, 18 Dec 2026 01:11:27 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=1.234.70.186
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797556287;
	b=OY5wBmKyebgqDHRlAqcYG660sG9vmuYFt1KEBtUzMgU8Tls78EEFg7yzRwRtD+lAjjKd
	 ZFxic2hX73paToRpeXgmL9HfDV/4oZvMYdhopAC1U6x+AHC8kMSLWIYarcSeJE61feLxq
	 5Nr8GCJOqbwXIcx0K4RJDkfSDeeIHa9E8aVGSyaJHWA235KLLHiCik98dkoBH4qSBoNOw
	 P3fuvgT/HjNjYXQO+7y3Ei84Z4L59Mp2YYmqS1pN8Y+5BLCZGFobu9g3TZpHhDv5VXVE6
	 S131r77cbjbbZW6eDOivaIGqUCJyQLMBznOfwNlgtZukc9IeOLSnbz+XAHGGigd3ppw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797556287;
	h=DMARC-Filter:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Content-Description:Subject:To:From:Date:
	 Reply-To:Received-SPF:Message-ID;
	bh=9KILvqK6XJF5xucuhD92db1AqCdzrVwjNDtRw4khbjE=;
	b=uAoNWpLa7SaFnqnbO9UV+q4nV6dWwCIt0CCD5CUybBLbn5Q6oqeRLQCNcGl/sM7Jipr7
	 iJYMcWy9i9eXspZJQWQafewTTYMKx6mU5j7NwBtHO+UrmMFZoBus+4qGhP0rq33mBmIJj
	 r0/NgY8kE97u9XhgSnZIYgGF/pOyrHz1NTgufqBUEg8+/UnwHIFBnJoVPpCEZ3SAwgCjz
	 /uL0afhul822gu3evuW4fxR2aysi9AjdGesasp07JLJz0u2SWItLLX7jYxlP5rbenFgGL
	 q5RRcsIHyxvdhzmNXzgVJwiM0LbuKgJri8AYBlOE5hrokepBkLB8KRH8jcqc7IFM9yw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dmarc=pass header.from=seoulsports.or.kr;
	spf=pass smtp.mailfrom=seoulsports.or.kr;
	arc=none smtp.remote-ip=1.234.70.186
Received: from bsgw-00000282.cafe24.com (bsgw-00000282.cafe24.com [1.234.70.186])
	by smtp.kernel.org (Postfix) with ESMTP id 7AAA81F000DC
	for <soc@kernel.org>; Fri, 18 Dec 2026 01:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 7AAA81F000DC
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=seoulsports.or.kr
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=seoulsports.or.kr
Received: from [13.141.18.253] ([::ffff:13.141.18.253])
  (AUTH: LOGIN tennis@seoulsports.or.kr)
  by bsgw-00000282.cafe24.com with esmtp; Fri, 18 Dec 2026 07:04:27 +0900
  id 000000000C86EFB9.000000006B245C6C.00002EA9
Content-Type: text/plain; charset="iso-8859-1"
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Description: Mail message body
Subject: Re: Investment partnership 
To: soc@kernel.org
From: "doha consultant" <tennis@seoulsports.or.kr>
Date: Thu, 17 Dec 2026 14:04:27 -0800
Reply-To: info@doha-consultant.com
Received-SPF: softfail (Address does not pass the Sender Policy Framework)
  SPF=FROM;
  sender=tennis@seoulsports.or.kr;
  remoteip=::ffff:13.141.18.253;
  remotehost=;
  helo=[13.141.18.253];
  receiver=bsgw-00000282.cafe24.com;
Message-ID: <courier.000000006B245C6B.00002EA9@bsgw-00000282.cafe24.com>

Greetings

How are you doing? Do you need an investment partner for any of your projec=
ts? I have many investors who are willing and able to invest in your projec=
t.

Send me your WhatsApp number or Mobile number for faster communications

Warm regards,
Ahmed Ahn Abudadi
investment consultant=20
