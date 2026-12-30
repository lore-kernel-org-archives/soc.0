Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798595900;
	b=sYYlyPyRGgd3gyIII7WhwpqTcIIqKj/0ZAoF3REgc+biL7ifpNQLELDMMVjMLi7zZMtv
	 2GHh0x22jXgZjCuxS++4BEBomlt13FoYCIxWM/uoKa5ftk+cdVd89gtj3T+lVuBSuyIkx
	 OCTlSfSoNtAadlnW2uiM5ynrt7VwstnODP96haYZRfo3RVFmwrI6EejONiKOPzJwa+6vu
	 x9LC8VgGU0dcrbfa7a6GdqgbSKKnMV1yW0wdQX2muOHHyzo7cYInR/xyUR1pV5EZZI1oZ
	 K3hZuGR4EZdi669UMNJ8Wc7hWbHelO/R5M8v62p/gJpEmO4Y2DSVStLMGMmjq3lUesw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595900;
	h=Received:Delivered-To:Received:DMARC-Filter:X-MailGates:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-originating-ip:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=H0Nh35UlFl1OP5md8f2EysXv1DIXriJNvN/+Sb/L/yY=;
	b=kihlmDF8bGUCIZ+PJRMOy1Fv5z+aApG2ZJlI63K9pfHu1ZUHs6EGr9CKjNqRG6ZnQlFA
	 zv9hxUg0OAb/nhs95LH5FcsmM/u1z43eRLyIhHpz29NDJ9U9Y/Wsy+zrnhuLqlEyMyiv6
	 OIJFp4rzzlmSJamfkt06D56nyvZcTIyAWBq3deo7EMberSO8mFaWCodKmkdlCBgMm1xth
	 /dUQh9HqFg/Y9StAqnSVVhg0iiv2VE2MofDpuRQQ2J5UjT4naINM7h8Bmzk0zaQrtPjNE
	 h9CQLy/fGgrJfsHUF9SYeKwJlDUmrUtS/wYJ4R3icJ5tX1EwCltZzuZw+aksmK1WdJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C1F606A31F
	for <soc@lists.linux.dev>; Wed, 30 Dec 2026 01:58:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix)
	id 600CC1F000D9; Wed, 30 Dec 2026 01:58:20 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=113.204.237.245
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798595900;
	b=bccGwT3LO0RH5/9LEIShECJHjXIJn1YtqLmL3i80P53SI2KjmCTcj8R5qer4yAKq8s1c
	 3P9TAQC2AyE6hV6/zoLykzUdXxKZlCC1O2d3DcS3QygH6P+0VLS4X1BLxR24OUNhkgMhN
	 YTAHZIqtzq/WsDbIeF5qGCCAxojyEOl1Qe/76na86QQvLqMOTL04Nr/Ga8iQRk1h1TI8S
	 UsXHej25VjtshgpxGRtXGilelqw+UYTsNRQut6/DIlJWx/tgl8nIPQCfyrQ0KvoKIF5nP
	 CLV+iKj84pRL093Pm50xTRw1hEY8cgqnYYrpa+lZIObHBZOAe+w3NbNbXHoDMfYolAg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798595900;
	h=DMARC-Filter:X-MailGates:Received:Received:Received:From:To:CC:
	 Subject:Thread-Topic:Thread-Index:Date:Message-ID:References:
	 In-Reply-To:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:x-originating-ip:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=H0Nh35UlFl1OP5md8f2EysXv1DIXriJNvN/+Sb/L/yY=;
	b=nDi7ZStDoK+yQZ6jw3vZPamWnqqSNwHIBZs0RoJa7jSm1TZDVAy0cDxU6bbuZaU0Uy+F
	 153zwSlnpuG6K9O7nlCTXJqNGerEqFXonQYJHG0u/+RBEYPBf5eLBHZ+qBz4h3xlIqqU2
	 +p0AdMIvARyBZ2vo0l1mJvpnhgc8aQpXm2UB4+NFZcnvhxGZ4vOSVpXitbbpbWJE9Mc2P
	 1Mn3xXCpT/sxNJ+JAVDqlLhuTKPKLbaJJvy5MqpPy3jm01vwJ2JavbUV5uqi7kflWx93K
	 c13JswVfkVGCoiiw5Uu8EAwGN9Boi5i97wF+FSPDbc02bz7fCOhTkvQ2VFLXY/+CfeA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dmarc=none header.from=cqplus1.com;
	spf=fail smtp.mailfrom=cqplus1.com;
	arc=none smtp.remote-ip=113.204.237.245
Received: from mailgates (mx1.cqplus1.com [113.204.237.245])
	by smtp.kernel.org (Postfix) with ESMTP id 5DA0C1F000DA
	for <soc@kernel.org>; Wed, 30 Dec 2026 01:58:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 5DA0C1F000DA
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=cqplus1.com
Authentication-Results: smtp.kernel.org; spf=fail smtp.mailfrom=cqplus1.com
X-MailGates: JQAAAAAAAAAMCGgUOm5SZHp9cTMyHikHNGZ3bGAhDmBscA86TAJQaQ99HFF
	e
Received: from 172.27.96.204
	by mailgates with MailGates ESMTPS Server V6.0(70955:0:AUTH_RELAY)
	(envelope-from <qinjian@cqplus1.com>)
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256/256 kem=secp384r1); Wed, 30 Dec 2026 09:59:31 +0800 (CST)
Received: from CQEXMAIL.cqplus1.com (172.27.96.204) by CQEXMAIL.cqplus1.com
 (172.27.96.204) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Wed, 30 Dec
 2026 09:58:09 +0800
Received: from CQEXMAIL.cqplus1.com ([::1]) by CQEXMAIL.cqplus1.com ([::1])
 with mapi id 15.02.1748.039; Wed, 30 Dec 2026 09:58:09 +0800
From: =?gb2312?B?cWluamlhblvx+72hXQ==?= <qinjian@cqplus1.com>
To: Andrew Gaylard <ag@ffroot.co.za>, =?gb2312?B?8fu9oQ==?=
	<qinjian@Sunmedia.com.cn>, "soc@kernel.org" <soc@kernel.org>
CC: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>
Subject: Re: [PATCH v8 6/6] ARM: configs: sp7021: fix defaults and enable
 existing device drivers
Thread-Topic: [PATCH v8 6/6] ARM: configs: sp7021: fix defaults and enable
 existing device drivers
Thread-Index: AQHdl5vNLzNZ4hh5jEG6/JOh7+BYy7d00x/q
Date: Wed, 30 Dec 2026 01:58:09 +0000
Message-ID: <6a4f33c890c1481895d5972646b55ff7@cqplus1.com>
References: <20261229135107.209293-1-ag@ffroot.co.za>,<20261229135107.209293-7-ag@ffroot.co.za>
In-Reply-To: <20261229135107.209293-7-ag@ffroot.co.za>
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
