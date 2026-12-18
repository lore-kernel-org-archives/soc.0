Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797571662;
	b=5P/UM6KqePEbeaGPBGoaZk5XhFzRgV2mSJTofXVujv9k8LjvM1ny2X1jrkPsZ9rwYcUE
	 OclM7STmMJQwYujyctbSXe+k0qpQbxIjePfnVaq51FFheGm/cyEEdDhh4ZwUhQVp0gIhU
	 cxv5JrHFurQkPrvG2DI1hQ1PNBehviYhgMf0HximSBgANCeMkDKcHi2PBwK7MS/4z4hbc
	 /LcT6J6DO057gHIZeZ+uiRR54Bw9QPGNJFkA6jF/Nd1xlseoNiqBfWHOl8DrAxQV6WTMU
	 RhX+hvdiGvjDsdAwKhL7e89mPtfd04wMvQ9S//ygTxW9f9JiwPb1br24RaqQGdI7RRQ==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797571662;
	h=Received:Delivered-To:Received:DMARC-Filter:DKIM-Signature:Received:
	 Received:X-MS-Exchange-Authentication-Results:Received-SPF:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=7gMsl3aDGmsr14fHLw6GHzGUCJy7IkeErZsJhWSLFK4=;
	b=f2968qo2ipEouoFK2FoTe8RFL0H597kCO2gWAn+sMi8ee2/PDYhFGVWMhnk2kHSMKoM9
	 Oqjt8XRlb/kz1oRDy2aPfqdZ1HdkNN66E0jX8DJ6vNjDjmJxWDT68e3G/Hfm00BqRQOos
	 xROvPUf+EG9D5GaRQyB5ihV1KlCEcze852DMoXKvtWpaV9Qg7M1Dd1bhdkkKnGxBtdNHr
	 CFtN+sldSZ9rfop9IoP8R1kI74K2u4IcyBgWXv+3V+EdUWzXNRu+FwO0BWBAw9rJtYB3d
	 1YX2C5bruwm0lUfx+r2+zMLQ0GWvqxfK33abAPoSG/Ii40LNHhgAf6sLSbH++aRLwmQ==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dkim=pass header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b="ZO5ouoP/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA8EA606A31D
	for <soc@lists.linux.dev>; Fri, 18 Dec 2026 05:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=ZO5ouoP/
Received: by smtp.kernel.org (Postfix)
	id 4C5F71F000DA; Fri, 18 Dec 2026 05:27:42 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.87
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1797571662;
	b=HXnBEbe79WfkAHyLR+hnHtzsVuFGXim50aE9aOD2jcb35S/PGu6cLYZD8UnojT10IYZz
	 gd17c3QqD8WN6WRmtcNR7gIa0N4a5mTsEagfQd23HNxjzbMbPT+dE0hkijLy7K2bICi4E
	 LtiZzz9Ax+z0bbcc2h27Sqzrd4j5oE/2Pz7GmkbiWeS+LqwjMpCPBIGf94finWDzDT2+6
	 lO00uSJXf0PLUUzausThlpoFKjdHXBoZZhlxV1c4Pd0yRuF0FMe2Fg6Yn/dLcGeLlrVSY
	 +F9pjUtMnPsJg6qgJQHV8PnXkjgweHYOL0IStDkNfZINx7UjBafKTraN/6L8WjpzLbA==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797571662;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=7gMsl3aDGmsr14fHLw6GHzGUCJy7IkeErZsJhWSLFK4=;
	b=CQfFQ9GhWaizUOpbDrtydP5z+l+DGFhr4NbeSwTRRG6EW1j9z28qqqK6woAQYqBCFEwa
	 uJmpywyAdjlViiYwqlclstBDZWG+HzEisL/XJNJwC3bfXFsXEpY5dbw0U7xt+aZwUIoHF
	 uL8NJJsgr9ggdP019ezVpHhVFhP6AB6tu9PZKddfjJVC+4gVJG79GGmaNSDsIRS74dBQn
	 pDsRDUmCLLS7DNJ37vlK+RN+Jlb8nirG9ZDktTpfcvEGzm60z8N3x07VN73ANyOKVYrZD
	 tETWbdbjWhDGcQLYtP2CFRx1SF19ipFWOd+x04a78ywMeafu9iMczkWPpwqdJgK0oJQ==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b="ZO5ouoP/";
	dmarc=none header.from=axiado.com;
	spf=pass smtp.mailfrom=axiado.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.87
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11021087.outbound.protection.outlook.com [52.101.52.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 824291F000D9;
	Fri, 18 Dec 2026 05:27:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=ZO5ouoP/
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 824291F000D9
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=axiado.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=axiado.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YzUgksvMqeurgcuoqgBR1DRUIFfctyvwupWy4Yc+uBowYTCI3I21BdboTfdwSX1TIZfQDasLJjcJplG8TbDtn7hDKqX0/aobm9vziyBtxav+fPE9wxfGExnInnnnXXIJi7E1R3rxz2jcraR81pUeUSdFJHn3N4za7PiIPv1RhRWcjhPI9a4XrwL0vrbbEsqd8eLkJpO4ooQwKTwOfjtDk88ipGnQYrKJxysYiBCkUcI+YaSUzSP0VOFrB7zCgUQijLhunfgBjwAaQfQtbFiTrpxhpE25I0BOh2D6byyyML+3K5+CrH90r1OHd0K9Y1xOS7aRPp1Y6WAQdbzg79KWEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7gMsl3aDGmsr14fHLw6GHzGUCJy7IkeErZsJhWSLFK4=;
 b=cG3mNdVCBQRcN0LDjUcoZ72E6VVXqdg7NiGqZqKFwA5LVtgRcBOEeL81fUJg+8gcIAqo5PGRRR5nQEPtCAtF0HsI1C9xdRygjSFX7eR+xnkz7rxajElQRrU/lIh5DRVI8u5JMOFWHtfaKiBpHYh3hVyihiv89u1+irqUAAg19V6UZWB9b94ONt6qOj5bToNugJN/nLBf9l6ucfZH1UD2sNfGqwVIL39OSYGOQJSjkUEvHCnr2x+4CL2lZyv0RWszdwOjbt/v9yRd/QJ0aEYwxxhkDcG+282hZJ6SXpr6VGAVyQSbG009BW2U+a33lEdUI4b/wLldbUIQK05IZHXYLg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 64.62.143.114) smtp.rcpttodomain=arndb.de smtp.mailfrom=axiado.com;
 dmarc=none action=none header.from=axiado.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axiado.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7gMsl3aDGmsr14fHLw6GHzGUCJy7IkeErZsJhWSLFK4=;
 b=ZO5ouoP/WmWVOMEkerHA5WQwd9OhSf+LNUqOlkDCSECAON//Sz+gBDxH/v1Nmw9YyVlsGi58BntidUcUXUk84pU0sdBeylZ3u2iQsjQVotPwqXPfEkm24x6kCmrXgT60FYXrmFS08PsdMdf77muNXWQF3YpcB/a5JAtb1vzCHYhCBdxsckwnvGo4xlqW7aD79fthAVqlv8lEK5xxuEGWIdFZ7sNGCz4HakeN493T9Dl7Tllm6QyVS98NItdJf5a1nFMDItSB4TWlEy6NE5k320m7EJm3nIBCqzfLoRFwd86qM0BUNh+2JDcRh6HXisCQI+srZT8raGRaPxKGpTv5Mw==
Received: from BY5PR17CA0020.namprd17.prod.outlook.com (2603:10b6:a03:167::44)
 by DS2PR18MB927640.namprd18.prod.outlook.com (2603:10b6:8:32b::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 18 Dec
 2026 05:27:38 +0000
Received: from CO1PEPF00018868.namprd03.prod.outlook.com
 (2603:10b6:a03:167:cafe::66) by BY5PR17CA0020.outlook.office365.com
 (2603:10b6:a03:167::44) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 05:27:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 64.62.143.114) smtp.mailfrom=axiado.com; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axiado.com;
Received-SPF: Fail (protection.outlook.com: domain of axiado.com does not
 designate 64.62.143.114 as permitted sender) receiver=protection.outlook.com;
 client-ip=64.62.143.114; helo=smtp.corp.axiado.com;
Received: from smtp.corp.axiado.com (64.62.143.114) by
 CO1PEPF00018868.mail.protection.outlook.com (10.167.249.153) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Fri, 18 Dec 2026 05:27:37 +0000
Received: from http://axiado.com (unknown [10.14.1.22])
	by smtp.corp.axiado.com (Postfix) with ESMTPS id 9A6844186B51;
	Thu, 17 Dec 2026 21:27:36 -0800 (PST)
From: Tzu-Hao Wei <twei@axiado.com>
To: soc@kernel.org
Cc: linux-arm-kernel@lists.infradead.org,
	arnd@arndb.de,
	broonie@kernel.org
Subject: [GIT PULL] Axiado SoC DT updates for v7.5
Date: Thu, 17 Dec 2026 21:27:31 -0800
Message-Id: <20261218052731.514971-1-twei@axiado.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PEPF00018868:EE_|DS2PR18MB927640:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 6c58c350-d731-4613-a79c-08df5cc7a0a6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|34020700016|376014|42112799006|82310400026|1800799024|18002099003|261021123027099003|261026140227099003|261026121527099003|261021121427099003|261028144727099003|10067099003|261102123227099003|261022105027099003|261009223027099003|56012099006|13003099007;
X-Microsoft-Antispam-Message-Info:
	ysqUQ11DiAwWmOpVlWxavsmrrZStebHkvTXpiL2xGTz8bL5EoRGfXvydtmD55rNEmK1gxWHpj8035+M5GJ+i8v/AAHO2EC8+4NA2N6lcQtBfZKkHjTUiFYLeCZNovsh7i/fKra/CM6pfFa+AhB6LRPSvqgvmBKC/rsUXr5w2OH84BWAPvQwpyG8utHEGppytYFWS2xSCj7TBrg8GfH58skEAXCd3o+7UwPHg6mhOykaenMpkPsgPVDuBlmtB7l93hGuM4UOj1x9Reg0u/Y7rHTUTB+ENcakhnx1DMUE9GI/qDkRUYkyNugzqoSLgP0g2ib8/h9LkUa9wKj8YLsHbUagjcu+1V+qAanH3Mj88f992jx8c/UW27V9WPcXmqg+o30j3nWvZDK5jjLPAGVK4BzNgYc0RF+PORM9GKvPr9+xv25h/O1zQxbkvsTbQwV1Sh+AfDkGEofoK4Qz77KIU2LKg6UBXZlxHZKMOAqbVmuhOlUv8DWed6TDeWJLThuf9/RfvEFbTtzbDen/cxX9zyVpFMOGrIRw/ASIFz5Y/vkiDrDj04Noqc/CB4u8Y+mZZ4YvaIriyr2Pau5irM3/ahXxYnTjaoShOYmVF4UygQldipLczhz2LwG0msbe17m9RVNn7Dv7zYHMIlPa8/mQofA==
X-Forefront-Antispam-Report:
	CIP:64.62.143.114;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:smtp.corp.axiado.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(34020700016)(376014)(42112799006)(82310400026)(1800799024)(18002099003)(261021123027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261028144727099003)(10067099003)(261102123227099003)(261022105027099003)(261009223027099003)(56012099006)(13003099007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	9dIOpqmcubroQfBVoqQ8vrsGbL177mbNKIR5lzhFvc8RSG6gxpENpmAZxCB8vqRTMCza/fkapirZKrCLSOZH69Yp0DYb96wTGZWr+CWgU9hmGJEyTpbC0t8Sf4kUDwNdFdutOrywK8LNzS70c4uNgsepN+jLCAxbMrfl0CzOC3GhHeiyXh8e5TWtUMPtTBT/Wzc9uooTtOxL+QskW7yfJXMKo1tWciNwr/pKncWhvZiGOGUH9KAfcSrqaY6a5s5tqV+nPAdEdtS8cF6U8ifqBew7V0se60HQ5xqOJcCpTvdCb79v5EfwC/pLD8EPaVbagZA62B0PZXpOcM7zVzN5ffY4yMy/jzI3TrUcZ2O0ctdm+lnXHbp1HdTTtbEJb+n60I+5qkRC0iCdNSvbSLI3m8BU3bHj/MOGItxgGcqkpf4ceRBu3oHNgb7+KHDZ+ybt
X-OriginatorOrg: axiado.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 05:27:37.2542
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c58c350-d731-4613-a79c-08df5cc7a0a6
X-MS-Exchange-CrossTenant-Id: ff2db17c-4338-408e-9036-2dee8e3e17d7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=ff2db17c-4338-408e-9036-2dee8e3e17d7;Ip=[64.62.143.114];Helo=[smtp.corp.axiado.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CO1PEPF00018868.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR18MB927640

Hi SoC maintainers,

Please pull the following Axiado Devicetree updates for v7.5.

As suggested by Arnd in the previous discussion [1], I have rebased
the changes originally submitted for v7.4 onto v7.4-rc1.

This pull request includes:
  - Initial Devicetree support for the AX3005 SoC and evaluation board.
  - AX3005 EVK compatible string in the Axiado board binding.
  - Minor hexadecimal formatting cleanup in the AX3000 Devicetree.

[1] https://lore.kernel.org/soc/20261028193648.73841-1-twei@axiado.com/

Best regards,
TH

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://github.com/axiado/linux-axiado-dev.git tags/axiado-soc-for-7.5

for you to fetch changes up to 8ab3bcd1ac6b470752d985b8dfae61430c151835:

  arm64: dts: axiado: Add initial support for AX3005 SoC and eval board (2026-12-17 18:44:51 -0800)

----------------------------------------------------------------
Add initial Devicetree support for the Axiado AX3005 SoC and AX3005 evaluation board.

The changes include:
Add AX3005 EVK board compatible to the DT bindings.
Add AX3005 SoC and EVK Devicetree files.
Correct hexadecimal formatting in AX3000 Devicetree.

----------------------------------------------------------------
Krzysztof Kozlowski (1):
      arm64: dts: axiado: Use lowercase hex

Swark Yang (2):
      dt-bindings: arm: axiado: add AX3005 EVK
      arm64: dts: axiado: Add initial support for AX3005 SoC and eval board

 Documentation/devicetree/bindings/arm/axiado.yaml |   6 +
 arch/arm64/boot/dts/axiado/Makefile               |   1 +
 arch/arm64/boot/dts/axiado/ax3000.dtsi            |   2 +-
 arch/arm64/boot/dts/axiado/ax3005-evk.dts         | 327 +++++++++
 arch/arm64/boot/dts/axiado/ax3005.dtsi            | 844 ++++++++++++++++++++++
 5 files changed, 1179 insertions(+), 1 deletion(-)
 create mode 100644 arch/arm64/boot/dts/axiado/ax3005-evk.dts
 create mode 100644 arch/arm64/boot/dts/axiado/ax3005.dtsi
