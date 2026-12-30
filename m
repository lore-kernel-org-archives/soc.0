Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798595873;
	b=jQ6MoY9O4Wjv11C1o3SPP2jinKPALVxlNMREODk14x9DDAGRPOwAZzpwlfwbsMYWvaZk
	 UyGdix1hbVj+iXPzySwZQOisSzi5g4y4t6+qZMaddQhisVuFRcqV+k24hRfMs/1YWZsAw
	 p7jag8fVk/ew9GrfawlgRDzDIzggCsY+fvWcqDmOIrsZNGkmOQm3LXZ+ZNg0oOZbRbEQH
	 P/LTzLdlBDQ7KejDh4Yk1//7Npt0UzR5Yc8Lk7uDrZCJsv5k9KLvOquRWglm/nQ4cJBRV
	 m2rvosVFPg5hjx3gJ7srBW7xOLSFtEwwV84QSyrtjWgMwJWgMOoJ5RozLhbpSt6KQCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595873;
	h=Received:Delivered-To:Received:DMARC-Filter:X-MailGates:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-originating-ip:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=H0Nh35UlFl1OP5md8f2EysXv1DIXriJNvN/+Sb/L/yY=;
	b=nj7G1osD0MzLBJI9ArlIAHOEPbgjAosvJdhZQIJaOXkmcaG7vLgqxanwiMkL/jGsiElO
	 q1VyLotH22phHIEz/fCNHd/n9nPcInGk638tVSxaHKez9+Nw5qodpHhBhmGR5xM5zXVTi
	 gKoaCoeuig7eeDzXPqkxbahzcfwPdqKVffXG2V9xHcsF56sWxWGsRdFhCYmvDR9OBQQ3f
	 qTp1wq/gvpWFDT/zhPMjVF5xP/UiaABUBbzEtKXMtzpCileQR06i9TvqDt8HeEDC5FHqj
	 2Ul/cHHMA/GSj5rwbysa/IY8ipbHJh0sYeBOZOin3J/XntHqPK6Jsb4/4ygA4Jip9Kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEA60606A31F
	for <soc@lists.linux.dev>; Wed, 30 Dec 2026 01:57:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix)
	id B389A1F00AE8; Wed, 30 Dec 2026 01:57:52 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=113.204.237.245
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798595872;
	b=dSSVVaYznsXWPHA13z06ta57koPOsQhkB95On57qUanUSzBwn452yOLt7bzSLSsRx0DI
	 y9SVA0QI4zyXdMaHhGgup3tOFhjNQnkCt7dBOsJqn5MgfEdmQUFxN771GdnsoMbNzyUAm
	 0/deHP3b4kILe1StmNcnE/L7tYiOdFNarxoiSWP7joDJB1fEcjgjQpIcv70LMgFpr9avK
	 SXvXhAZVVXCG2EfAIuSc2blShjrIb14z7uyFdAbUrcMPQjmVSh/Ui/HbI9ivn+N6BY2xc
	 IApMadytbCYgD5j8vZsLLz0a3MlD5Dn/1GJvHacUqyCeKB2EwnHkmTi/VqpY2NrjSfg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798595872;
	h=DMARC-Filter:X-MailGates:Received:Received:Received:From:To:CC:
	 Subject:Thread-Topic:Thread-Index:Date:Message-ID:References:
	 In-Reply-To:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:x-originating-ip:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=H0Nh35UlFl1OP5md8f2EysXv1DIXriJNvN/+Sb/L/yY=;
	b=VnW6bmXpqxTQ+lb8x/aqd31eqsU+iY26dlYYW2D/65iaOTfzKTimnJjnHbubBNpuHRdh
	 NVIJzWcbICIZfoyInKkO5AJJYoqqPCJUPIjrIe6mKycdgdEtVFx7rsYOG9I9HYM3YuVrt
	 f/l5bE2WrYNnXV9KTVVkIfRCfVwReOx1XCIIExAs2ym9MZaHqB/+mV6+BsY+meyCOrxmT
	 nQb6aMvjITDUmDxIPTRXQvPhuXYaGWnxg1wsJvojWO2vqhHqGzbrUabXHVr6mLXXFsGdO
	 8voBWHGsZvKJmjMY86pLat8OM4bcucnqlroqS/0XmfRErm6S+JBvfyiHQrceyuDByEw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dmarc=none header.from=cqplus1.com;
	spf=fail smtp.mailfrom=cqplus1.com;
	arc=none smtp.remote-ip=113.204.237.245
Received: from mailgates (mx1.cqplus1.com [113.204.237.245])
	by smtp.kernel.org (Postfix) with ESMTP id 9A8AF1F000DB
	for <soc@kernel.org>; Wed, 30 Dec 2026 01:57:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 9A8AF1F000DB
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=cqplus1.com
Authentication-Results: smtp.kernel.org; spf=fail smtp.mailfrom=cqplus1.com
X-MailGates: JQAAAAAAAAAPIBY7HwYXAkwxczQbVm0RCndNanNwfwYoNXg3A3wCHzkTFFp
	e
Received: from 172.27.96.204
	by mailgates with MailGates ESMTPS Server V6.0(70967:0:AUTH_RELAY)
	(envelope-from <qinjian@cqplus1.com>)
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256/256 kem=secp384r1); Wed, 30 Dec 2026 09:59:04 +0800 (CST)
Received: from CQEXMAIL.cqplus1.com (172.27.96.204) by CQEXMAIL.cqplus1.com
 (172.27.96.204) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Wed, 30 Dec
 2026 09:57:42 +0800
Received: from CQEXMAIL.cqplus1.com ([::1]) by CQEXMAIL.cqplus1.com ([::1])
 with mapi id 15.02.1748.039; Wed, 30 Dec 2026 09:57:42 +0800
From: =?gb2312?B?cWluamlhblvx+72hXQ==?= <qinjian@cqplus1.com>
To: Andrew Gaylard <ag@ffroot.co.za>, =?gb2312?B?8fu9oQ==?=
	<qinjian@Sunmedia.com.cn>, "soc@kernel.org" <soc@kernel.org>
CC: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>
Subject: Re: [PATCH v8 5/6] ARM: dts: sunplus: add Tibbo LTPP3G2 board
Thread-Topic: [PATCH v8 5/6] ARM: dts: sunplus: add Tibbo LTPP3G2 board
Thread-Index: AQHdl5vJWV/MaOt+ZUmZVw82avBCRrd00v7Z
Date: Wed, 30 Dec 2026 01:57:42 +0000
Message-ID: <a09a87550cd249609eab9b7bbbdc9244@cqplus1.com>
References: <20261229135107.209293-1-ag@ffroot.co.za>,<20261229135107.209293-6-ag@ffroot.co.za>
In-Reply-To: <20261229135107.209293-6-ag@ffroot.co.za>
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
