Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798595825;
	b=goCTNc7Puu9G5DSFrxtxFKE25H/iIALOV5qGutTKrH2LciPuBV2W+IG1eTvhuP2UhSTJ
	 1JdVZVQw/2oOjKM046SZiD4yqIV+EAbttgtJwGYQhPluvpyOOuUyagPden1c64kPhOCX/
	 vSwRKtkeQ13cahFgTQ1CRAH1tVpCH2ahQnTyxTYdYn0jKIGDiQEs4T+PDPMeUtBWH9qmX
	 gVRceCYLrsrRgIuinbiO0cLLLJ8MUb6fhEkyjybjzyTP/FpALaUEsmb7gAVoyoJxfZ22x
	 Kb+eLegFY47x6GamJZQR32sJN+pwQ2pTloocrSprcp1bOgcwibcgjzSC4Isky3Zo1uQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595825;
	h=Received:Delivered-To:Received:DMARC-Filter:X-MailGates:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-originating-ip:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=H0Nh35UlFl1OP5md8f2EysXv1DIXriJNvN/+Sb/L/yY=;
	b=PrlH3tHn9ZOf+7nVnlZkjCILINS1+hXle9ja9a6qKPmDFnMhvuawLds2PWh34+siTKKZ
	 SS3moojMRC8S280bI1MRkyJBjYaBjZeDTSFEC7xEtj3sIotzfT5CINGzmJPabVjzJECBj
	 XWBcTx+GJqqA72PTBeBdRcwADv+kiHSCL6Q36iAOb9N/g82LWCTAHW/WVq8xLO84h/03c
	 so9S90YE4UnAiN67L0Pti8SG+/N8xylX7VdgfJM0jpsdOaItuUc43eSSh/vdxpITUkgsy
	 bWsiYURE09t8xnp1iKlQ1oJc5rgiwVlF+EY2L8MN3Py2EyP/OA0P03kXzb3nO61u1mg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51485606A689
	for <soc@lists.linux.dev>; Wed, 30 Dec 2026 01:57:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix)
	id F00971F000D9; Wed, 30 Dec 2026 01:57:04 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=113.204.237.245
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798595824;
	b=y8EwdiTkujescNb9og1G5zNoaW5lra4yf0pnRS6qV7xaVwUO/8v5g15eA8W4jXUqZntN
	 ONEUPt9LGA74vOFNRYTVatYJ8FN0CzHRmDRRiA1q/M5jEO5UWaFWDfxGD5PfE7ejW8Z2F
	 KL07mM0S8fTm/JXwYNV0wLuqgxcryi7aWYNo0x+O+XYMfzwgbV+BnAv44Ve2eASl3O4ET
	 M6iBLiAO4ZSWN7hVdHYCIm99B0J+EPj08or7A1qxJtRHr7Y3Y61QInL5QtjZKHzSm2WoD
	 S18cS9SYkEP70+maL1GQck4BWgyI8sGSEsgULqWiNpu0Vop3kyZkNA/lz88cde74aHw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798595824;
	h=DMARC-Filter:X-MailGates:Received:Received:Received:From:To:CC:
	 Subject:Thread-Topic:Thread-Index:Date:Message-ID:References:
	 In-Reply-To:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:x-originating-ip:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=H0Nh35UlFl1OP5md8f2EysXv1DIXriJNvN/+Sb/L/yY=;
	b=dsTsm/V2yagRd/N+GxaHH1iPwNbKlbNAjBMOm3mm8vZvWXh0s0gajoWyX8hT8oUhDBWK
	 j5HmgUMrYfLv7XWcSEtKIgXFAcOzf9kChbR1k9ahQ54SsO72+/JBovcqAmTLnjNbfgc3u
	 yWv9VgrUK3508pM2Hx3p7nulOKrh6Y8RLx3j2EHCsFlvC/h+6OJJDgbsd6dxgLVreAGhD
	 tYgH9r99djifgJojAIoKxGckO4Dr2hEfKSL0g/z+Qxs1nZBqa88tELhVhTRpJgmbIrWhM
	 Q3hrTBPIHrRtZmSs9N8t2AxYH1yW9beQ6e27ZzYjyTwaaAdGeT2SnnJjwBYxnPAQt9A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dmarc=none header.from=cqplus1.com;
	spf=fail smtp.mailfrom=cqplus1.com;
	arc=none smtp.remote-ip=113.204.237.245
Received: from mailgates (mx1.cqplus1.com [113.204.237.245])
	by smtp.kernel.org (Postfix) with ESMTP id F3B971F000DA
	for <soc@kernel.org>; Wed, 30 Dec 2026 01:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org F3B971F000DA
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=cqplus1.com
Authentication-Results: smtp.kernel.org; spf=fail smtp.mailfrom=cqplus1.com
X-MailGates: JQAAAAAAAAALEFATDiMEWnoGbGMzTXwoBj8KdhZ3KAN4dnsMS0QcLHgdfWZ
	e
Received: from 172.27.96.204
	by mailgates with MailGates ESMTPS Server V6.0(70947:0:AUTH_RELAY)
	(envelope-from <qinjian@cqplus1.com>)
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256/256 kem=secp384r1); Wed, 30 Dec 2026 09:58:08 +0800 (CST)
Received: from CQEXMAIL.cqplus1.com (172.27.96.204) by CQEXMAIL.cqplus1.com
 (172.27.96.204) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Wed, 30 Dec
 2026 09:56:46 +0800
Received: from CQEXMAIL.cqplus1.com ([::1]) by CQEXMAIL.cqplus1.com ([::1])
 with mapi id 15.02.1748.039; Wed, 30 Dec 2026 09:56:46 +0800
From: =?gb2312?B?cWluamlhblvx+72hXQ==?= <qinjian@cqplus1.com>
To: Andrew Gaylard <ag@ffroot.co.za>, =?gb2312?B?8fu9oQ==?=
	<qinjian@Sunmedia.com.cn>, "soc@kernel.org" <soc@kernel.org>
CC: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>
Subject: Re: [PATCH v8 3/6] ARM: dts: sunplus: add PWM, watchdog and MMC nodes
 to SP7021 DTSI
Thread-Topic: [PATCH v8 3/6] ARM: dts: sunplus: add PWM, watchdog and MMC
 nodes to SP7021 DTSI
Thread-Index: AQHdl5vCiyQfa6zlNU+wcGSdBvg2I7d00qfc
Date: Wed, 30 Dec 2026 01:56:46 +0000
Message-ID: <a1e8f7d7f42e441580f52bb6f34e72b1@cqplus1.com>
References: <20261229135107.209293-1-ag@ffroot.co.za>,<20261229135107.209293-4-ag@ffroot.co.za>
In-Reply-To: <20261229135107.209293-4-ag@ffroot.co.za>
Accept-Language: en-001, zh-CN, en-US
Content-Language: aa
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Content-Type: text/plain; charset="gb2312"
Content-Transfer-Encoding: base64
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

QWNrZWQtYnk6IFFpbiBKaWFuIDxxaW5qaWFuQGNxcGx1czEuY29tPg==
