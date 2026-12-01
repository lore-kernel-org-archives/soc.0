Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796102505;
	b=0gCK4U9rKk/MG27U8hZRLV/bG7EdeHKxu2VhmV9cBR0CoZtWuTwddkrt7UDlS+Gk+vnl
	 43iwGrWpEea8n09ChzdoVEdklhfE+rHTghedcfsqpINGIEjHq4iw/bo/NGv39Ca81+QpW
	 kxxmgQftxWRz0FMT6N+etPdEupkKwizhcobQCnZQ7aCIFQ0e3+haodX3Ag6rqda6VmrEz
	 zClV910rCIj5rv/5Xlk+QOGcTnSV4EfwDc7Ci/wwbNriMs28az7ucGHbSgVmpkQjdXcrC
	 bKDUGDdswwayD7R/bpCjWuTF7XaEUhw1ZjWx1y3ClFyf30KwTCMU9nDXqtQTFnIQerQ==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102505;
	h=Received:Delivered-To:Received:DMARC-Filter:DKIM-Signature:Received:
	 X-Iguazu-Qid:X-Iguazu-QSIG:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:X-TSB-HOP2:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=xrxdpAl71v3i9iUsizxKwHGKx3YkCmhhkMpywO2OHw4=;
	b=j0ufQOu3AzS1ycqG654oxqjit0mKwBKUB8wVwMGXNQSJgJNXdbDdYRbhDVWLfHh0QOet
	 DL3/Q3O6D4iXBErXnyn7LLeMytL+U8LXTr1dWVAWLoUWpok68/0M13icWIM5RoE3wEF4Y
	 CfXRyH5D+7CElhmZGj1h1RseJcEMJ5m6AVbLUBX8RxTkK4VwdJXCy6f0freU2f4G9FkRA
	 M7miZsOQpRkwXq5oDDg2dar0Mp0DFEyew/3T40/m362qlDPI9kMXdfg5ZCn1QpNTsSiqf
	 sQeN5dLVj5H7qbWrfXwWdWx1vo97HFddTNXk77/wrYnGCLJrLBQ/667T56q9593GGcw==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dkim=pass header.d=mail.toshiba header.i=nobuhiro.iwamatsu.x90@mail.toshiba header.a=rsa-sha256 header.s=key2.smx header.b=BWnkfr5I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF4A0606A320
	for <soc@lists.linux.dev>; Tue,  1 Dec 2026 05:21:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mail.toshiba header.i=nobuhiro.iwamatsu.x90@mail.toshiba header.a=rsa-sha256 header.s=key2.smx header.b=BWnkfr5I
Received: by smtp.kernel.org (Postfix)
	id D10891F000C1; Tue,  1 Dec 2026 05:21:44 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=210.130.202.152
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1796102504;
	b=2LbweNa54mOlRFIZm1lO5vhXd7dgM39R4eUXW2HCj0ni53G9Ryephm1hFZnAWzNIZqNu
	 3r624rJ0+5AhESQ67BbseY29O5P8kXRUxLJqalClx4aM4FQ12wdqnx+IFWq6pvNn/336Q
	 /0H0dKQXprPUn+stcskwbMTGzPnegfukosrAAA418vDsUrt3gq+xLKaB979g0RYbuwSJM
	 755L/erKJGgj0ls1LvnSroiCRZIyDPuZAaEzquCdPxtc6h317moTQRIooTVrKB3Ekx1Qe
	 KVKuDUBOV7kMjmyLnPCu13+PdZizW9KaJg8a9SGg7tWw5FGcRHP6ABrAwkjR1W4nEgw==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796102504;
	h=DMARC-Filter:DKIM-Signature:Received:X-Iguazu-Qid:X-Iguazu-QSIG:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:X-TSB-HOP2:
	 Message-ID:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=xrxdpAl71v3i9iUsizxKwHGKx3YkCmhhkMpywO2OHw4=;
	b=f3ZyjpnS2O7jKcmc3rZwqC5M7ShjQRvGUlTvR3sslP/MeVpeZPPPeYtPhN6kFzx0jiBb
	 8VyTrXgbUw9SsHKQt0tl9ygcZEAO9QrzImjCfbNOIT9TMJKWLkG1MSJlwBwe+Fm52B+ed
	 g2TmqPg17M/+pno3h4JEqXo1SGSYe90WsIulPwmTDKaUGO1t5zUNQM4fO4fHGdH9W8xgU
	 EadI+1R0So/GX5GW3+BKZ3PeMJYnEFdJXwNOgRMK8qb7PFb87OToPqHN8xFWheO5hu3hp
	 jk3nWU9Gnldt7vXnE8OrJbXDVzIs//WpooIdA419pFhiyTIamPM3WP3NNBGGio/hgwg==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=mail.toshiba header.i=nobuhiro.iwamatsu.x90@mail.toshiba header.a=rsa-sha256 header.s=key2.smx header.b=BWnkfr5I;
	dmarc=pass header.from=mail.toshiba;
	spf=pass smtp.mailfrom=mail.toshiba;
	arc=pass header.oldest-pass=0 smtp.remote-ip=210.130.202.152
Received: from mo-csw.securemx.jp (mo-csw1802.securemx.jp [210.130.202.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4736E1F00931
	for <soc@kernel.org>; Tue,  1 Dec 2026 05:21:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mail.toshiba header.i=nobuhiro.iwamatsu.x90@mail.toshiba header.a=rsa-sha256 header.s=key2.smx header.b=BWnkfr5I
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 4736E1F00931
Authentication-Results: smtp.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.toshiba
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=mail.toshiba
DKIM-Signature: v=1;a=rsa-sha256;c=relaxed/simple;d=mail.toshiba;h=From:To:CC:
	Subject:Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	i=nobuhiro.iwamatsu.x90@mail.toshiba;s=key2.smx;t=1796102499;x=1797312099;bh=
	2cS6uftIcfprhSZWDr6XYt/xLX3/2Djd40w9mRZuLq4=;b=BWnkfr5INY7ZqvKStTncrG/7zoXBuA
	EeItUcJJcRQlnNyTvsy1gOLzVQVo9uMWQQEpVJBDEghnQ8TrGjurD/+gO4d+ZiVNbIkWA5NQ4uuk2
	WFjGgric5gyLL5EV0SFSlm4HaAuGUeg1pCtKCNXWm7dFjZCn2YQde9Yru+Waqrsfb2iU3OkH8uFVe
	kPjc/KGdRwGyS5IZTmvBCnSCoH1K61xD8H3i/fzU8ZZFQ5QEYTVpnzTXmsytPTp4+rWrTUOIB0PMQ
	zCynAQjAF7HCjIPxphIpgv3KZzTgS3MqtHkOmx1whwB6xmf91/qHQd3WcJ8FrQSMsKZR8/cAaYrcI
	bSsQ==;
Received: by mo-csw.securemx.jp (mx-mo-csw1802) id 6B15LdXV3522517; Tue, 1 Dec 2026 14:21:39 +0900
X-Iguazu-Qid: 2yAbSJ9ntSAAWJmk8l
X-Iguazu-QSIG: v=2; s=1; t=1796102498; q=2yAbSJ9ntSAAWJmk8l; m=yBhAEar7752+UWAEU0JWZGbXrfCAFh+3WNu19HH6y2E=
Received: from imx12-a.toshiba.co.jp (unknown [38.106.60.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	 id 4jdq4f31x4zyPr; Tue,  1 Dec 2026 14:21:38 +0900 (JST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OoXLKThAuHkja/zAuoCTFpw0ng5vXNHGPhEQYOO+kmesHy27hDLxHJu4bXzJntMRSZQcqAoF6xXZxCuXpeNihcKAqlStwE87eX0GYowIoqN5eRu1KYNpAmmPaQJwbvgJCoMZBDGgFL5kw9v8oLfjWyZW65Fr+cELOFE9Vqd4tZXIHs3nw8mdMZk2a3ruMPtRaNwb4o+zpcJoMAznwMjpOj9P6YPUhJNfBhdBLs/T47sQ3dTWHo8/uPk8Pv5/XVSpsUzNOgBPRdwAtHnqpDxchw1qLbKNbKPMdwu9vo3cXUznXIL50mutJncEn9cBPBcU1vWi2RBSiNxoul4VhsnKbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xrxdpAl71v3i9iUsizxKwHGKx3YkCmhhkMpywO2OHw4=;
 b=uK6Xr9RkhzjrGr6os0h/A/qNqixmNkc40vPZkZhrN3Xujt6tSiTYWgkUoGKFDupz1c+LgED0vhnsCZXOTmRbvBtYs0/BArnfRuXHLrvd3C51FTmFgVxZXnVGtTq59rD2UNKf+HDxTdli7V1NJbKsnsPQ/f2ehyqoP4bzELc0Iu5xUYe7b2MW/mNYy2pqMDvkOfj8vBj5l/DPzniIZ53JA3oxjdC8d6F/PDBXBUE24Jp/d7K+jEWAnyML7phdETFT23LC8CFW88FQ9iUoB+8XyZhZB2Z3JkPYU/Jzxo9OonxaiwHTk4KwMf+NdVroUVCTbfGbaQmYpzvnK6sXF2VG6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mail.toshiba; dmarc=pass action=none header.from=mail.toshiba;
 dkim=pass header.d=mail.toshiba; arc=none
From: <nobuhiro.iwamatsu.x90@mail.toshiba>
To: <soc@kernel.org>
CC: <yuji.ishikawa.x51@mail.toshiba>, <linux-arm-kernel@lists.infradead.org>
Subject: [GIT PULL] Visconti5 SoC Changes for v7.5
Thread-Topic: [GIT PULL] Visconti5 SoC Changes for v7.5
Thread-Index: Ad2BU9Q35b8A7YYJRXiRc/AepfLLpA==
Date: Tue, 1 Dec 2026 05:21:34 +0000
X-TSB-HOP2: ON
Message-ID: 
 <TY7PR01MB14818E556548FB0B29D607E89CD4D2@TY7PR01MB14818.jpnprd01.prod.outlook.com>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mail.toshiba;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TY7PR01MB14818:EE_|TYRPR01MB12284:EE_
x-ms-office365-filtering-correlation-id: a03d5b82-c522-4b13-97d5-08df4f6af761
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: 
 BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|11063799006|261009223027099003|18002099003|56012099006|10067099003|261028144727099003|261021121427099003|261026140227099003|261022105027099003|261102123227099003|261021123027099003|38070700021;
x-microsoft-antispam-message-info: 
 2CMUJVBTh78nnUkOxulOyUF7C4z9fqIluKRzLQX6j7y0VuAcsmXak6NarE2Ooe6K5iREHeZCVFHP6JGdDi3LBWvkBmJ9PxWaoilGw4X1HGVtP11jloHTLiWcDoM7wOWSVu6fYV/MWbe9HI+XNww7YJH1J72Beyoc5L6xXcSZ/aa/VTHZjzxi2Ps7r/LY43FJmAlGAUVXMRWdL5Crs8fSH7qf5kKOu4ur2MwjDJaks1FYmMuP02IDY8XfhxMtlP0Kdw47TRFFOQ8AS7HXh3ZIKLO+xLfbsO/RCUg8ZgOWecegjNUR3TYyxEf/HeIS+5IYn7UCVYQkuLGq1T9lCtVJKp67BnG9WW+KV1dB7XLaXgrL9bLG5kmHRmoZZMzPxnsDsIf7LfiMFKEh49H2+vuykKiqHHO0w59HMS15cFxKlrt9D1rxdGs5Utjrrc8zgsuotp8GkKXtd8BsKZFG02fW/QDegsiF3L9nTpOZRWzoJq3pI/MspQEuiL/1BLP9B6E4SQz5TOgJ8PD353CMNksOG7pvMGvS5Y8Bel324+FC2NA6oiZ8rirH/BervGMpiO4r1B3jpk9A0qpzwCgF7D58JeWqscKDZD889DC4zKkCHWILucCLm+fq6fCdakASSZamacXOOjDUaPf/l0XoUKfIdaASLUN7lYzZ9eTw3FqtUvg=
x-forefront-antispam-report: 
 CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7PR01MB14818.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(261009223027099003)(18002099003)(56012099006)(10067099003)(261028144727099003)(261021121427099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021123027099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: 
 =?iso-2022-jp?B?RXlCL3YrNTE0ZTh3VXV6RlpHeUFMcW5SOWlqV2dqRFBsK3NBWC9lbWZ4?=
 =?iso-2022-jp?B?WFFSY1Q4My9HRVdQbmY1YUlZbElBY3p3eU94N2ZzRUxKNm1CY0JBalVP?=
 =?iso-2022-jp?B?eEp3Sy9oK2k5QTAxbExpbGpoU2svbVd6b2MwMFZTL3NPQzZ0YmVIV2dD?=
 =?iso-2022-jp?B?K2JKN0R4T2xOZnp5WkdoaFFPR0FFYzZTL3lmWGEzZWVJMDRXSEtkOVhX?=
 =?iso-2022-jp?B?KzFrU0lPcHNhZmFxSTg0elYyd3kvVVZqRjB0eE5ZcEFpZWFRSkVKQ2g1?=
 =?iso-2022-jp?B?TDBBTkFZKzJJZjlQMkxVQkNxcGdveGNJalE3UjhJaDF3MERSTnEvaWJq?=
 =?iso-2022-jp?B?d2F2UHhQUnhiLzJ5UEtCWW1VcTdoU3piMXU5RTRFZ0pLTGxGTnVFYllp?=
 =?iso-2022-jp?B?TGE0dFhyVnNaRTRVY3dzSUViY01CUmxTK21CaDVEQzdKRkFHVmdXcnlR?=
 =?iso-2022-jp?B?MTJGMnhuOVBKNElCUHpQMzh0bVNKTWNBL0tWc1dMKy9hY2M1N2dHRmdh?=
 =?iso-2022-jp?B?OHY3NXNLbUdEcWVIWUYrc3BpRUwwa3MwaExzbC9kVVR4UnNVa2pIbmZj?=
 =?iso-2022-jp?B?cGRsS2dPM0lBaytsL2hiUWxvZUpEL0tHL3l4YWdlaUtOSU9VemN3N3VF?=
 =?iso-2022-jp?B?bGw2d3EycGk2TjUrSGZJT0dNTlZDb1JHdzFEOVV5MnRITi9ob0I4MkFi?=
 =?iso-2022-jp?B?NHBodjJCVlFzQWVOU0JiVW1kNmdRanFUcncxNFRhMm9YdElQMmhWZndn?=
 =?iso-2022-jp?B?aGlsTUxMMW1HZ1BkaHNYU3dxd3dPam1mcEhCWFJDZVBKMThnQWpuZWZ1?=
 =?iso-2022-jp?B?QjZwc2xjQ2dWVDNVRldybkZhM0piQmd4K1VEczlJNVRTVUlMdWk4cmps?=
 =?iso-2022-jp?B?ZyszY0U5S2V0RS8xL2lIeXVhQjFOT3I0d0UzZ0t2WVVISjBVb2xQN3Jo?=
 =?iso-2022-jp?B?QTVPL2RDRTA2V1BpbTdGbjQ2ZUZnV1dOdTNZWHk2TkNWZzhadUI2L2NM?=
 =?iso-2022-jp?B?bXVEZHI2N1FKUXp4Z2tiMWwva2R2eEZoc3h0K1J0d2pyekVRRzN3anVq?=
 =?iso-2022-jp?B?RE9hMElvZmdHZm1OVlMydnNvNzl0TXBDU3ZrNWR3bjBrMSttM0czb2xM?=
 =?iso-2022-jp?B?Um96NG9uV3kwMENzS3BSa0NyVFIxZWJYemNoRzgwSTVGeWg3cUd6Y1RV?=
 =?iso-2022-jp?B?b3RxVVFlS2J6Tk90emFpOFlSbmRhbUdCRFZkSGpaNlJ6RHAvaVFwQm9w?=
 =?iso-2022-jp?B?Q1cxWE1hUmNEMHJKMWhuRGN1ZkVDaUo5Ty8zdlhnQ1p0UHg4MG5sczFo?=
 =?iso-2022-jp?B?a0VqYU1DcytnNml1U3BrTHhMbXc3L0ZOR3E2Nks3Nml2QWtXZWtONWRk?=
 =?iso-2022-jp?B?bHdjU092eDBUQWdoOFgrMkF0M1hVYWNmVGJSaDcrbzFBcllqVVpLOEkw?=
 =?iso-2022-jp?B?TFJLUmhlcEVJS1Y0eVJ3UTRNbEZNRkIySzBtOWp6andsTmdhcW9UK1ha?=
 =?iso-2022-jp?B?RHFGd1ZmY0hpTTgyNCtRQzh2R0EyL2RJcmFoakQwRnNWdHN6MGlFL1dx?=
 =?iso-2022-jp?B?c2szaW9SMWlXVTA4dHdJbEsvTnVWNk4wV3AxUmZPTUpxVDIwRjdzTFo3?=
 =?iso-2022-jp?B?SklWY2d5NHJrTURwSGoyZTlMclJGajVrdktmVWJ4RlpEcXJ2NmNMbGFO?=
 =?iso-2022-jp?B?aVJUc3E1eXFhQjhzSW9XeUE5U0NZVVUyNVJYYlFGR0dScC9jazAzNVdz?=
 =?iso-2022-jp?B?Y0dmSi9INSs1SG5xbWdsTjlnWkJORm54MjJQdnh2SzNra3NIdWlTZVZH?=
 =?iso-2022-jp?B?V1NiUjdUaThqeUhuSnhUMytQVG9ab1kwY0VQWGhnUitiVk5rTUZzOTVK?=
 =?iso-2022-jp?B?K1JSejBHMG1mcnQ2MllpdnRFMXI0K0dkdDdON2V2YnZRbEZaUXhUaUg3?=
 =?iso-2022-jp?B?eHM2Q3lFUTd3YzI1dnUxM2ZtanZ4aXN3NXBlWG1uQ0x2YVdQK01FL3ZP?=
 =?iso-2022-jp?B?TWd5RDNjWWZicGJjZEdFUCtRTWJUYXRhZFJSSGlzZzZrdU1Ya2Z5UGpK?=
 =?iso-2022-jp?B?Mld1Rzc3SWVEUmlOVjVWcmdqeHBrTWJpSmFld3ZaSi8zZDFrTnpPSEsz?=
 =?iso-2022-jp?B?ZnFWbEk1NjVZWkcvMndYUVRBZmg5THh3QnErTUlFbUpKaGFJWVJiRFg0?=
 =?iso-2022-jp?B?d3M3OThsVTZ5UFhtbkh6QWJ1TWFFTjdDNFF6RGVqZFRvREFWcTI2dUtx?=
 =?iso-2022-jp?B?dTNLK2swOG1SRjM0YVFBd0hHbWR4OGFCaHBOWUJ6RGtwRUhZMmlLNUhI?=
 =?iso-2022-jp?B?WmxuRXIyTmVXRnRQSEUwSlRzcFBFaWNIWkVGM3lZanp0bUwwdTFkQkUy?=
 =?iso-2022-jp?B?NitQYnMzRTQrRDAzZlZPeVBtaUViQ1JhZmIrMzA5SlcxYmlaWGt0akFL?=
 =?iso-2022-jp?B?Q0VkN054SmxvWU02Nm91ZmVUOE91KzRXYkVEV3lRU2YwYm4xTXhVWU54?=
 =?iso-2022-jp?B?Z3RySW5Sdlh2NCtNOUlXTDVlRHdpbXVYcTAxbERyRkRKMG0vbkVkQWEy?=
 =?iso-2022-jp?B?NkY5T0k1dz0=?=
Content-Type: text/plain; charset="iso-2022-jp"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: 
	MDjeADKGkAJONe0SCbFtON/IVLsWiO63FFSQwXPfYyKTApgHzZrzGU5bpqsRPDmk8kFn8De0Rbhw+ApiHJPx7gTNDGO6ixNof57+144rr2VDNsWWcHALeMpQEqexZM8H7aqV3jX93mgeH5IetrwulPvuU4UNtNBKkP7WW14d0Tya/wmMB2KFOkBJtQPrJoJSvB8gGy5KBN3XnCRA6zPVgPxmomBIlNojqKYkVTVA6LEdGofDhQO639TzS0P3JxuDrBTqaES+eCpuJXYDwFXQvCN2o3vKmH0pg47MmHL34xMmR9XKs9LcNeZXVc5K/+eV+Fen7L3pWnp4hFte+n5uvw==
X-OriginatorOrg: mail.toshiba
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TY7PR01MB14818.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a03d5b82-c522-4b13-97d5-08df4f6af761
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 05:21:34.5027
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f109924e-fb71-4ba0-b2cc-65dcdf6fbe4f
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: v8GANEEq/K4yR0rsigoA+xHJACAM4E/7iDai0FcfA2pNqvQ1vfr5meadYt0PkaEXOwLRb/L5FbV6nX3Cw5w2P7tO/uowEFLZf+3xatU9fnuxpkD9xgdT9SUSHySfF+9W
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB12284

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4=
:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/iwamatsu/linux-visconti.g=
it tags/visconti-soc-7.5

for you to fetch changes up to e48f3be8dfd425fa431439758bc32b5145e2d9db:

  MAINTAINERS: Change ARM Visconti5 architecture maintenance status to Orph=
an (2026-12-01 13:59:38 +0900)

----------------------------------------------------------------
Visconti SoC Changes for v7.5

- Change ARM Visconti5 architecture maintenance status to Orphan

----------------------------------------------------------------
Nobuhiro Iwamatsu (1):
      MAINTAINERS: Change ARM Visconti5 architecture maintenance status to =
Orphan

 MAINTAINERS | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

