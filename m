Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796370168;
	b=kEserfNs/fMeTliuwAaZZPMng3s8R6Etogg5vwMxu/trL1+/hu8xI4ChBRiiwPDs4M2i
	 GUIuzJDG2sFdVg/zMwZ0HB+VOJLJf46q3I7XuQmA2Iwcv3ilnJOBmU7UuGQwpYPvna8QB
	 6A/Mq/+eyuEnJD9mT5CkgVFHfE3pZrP41B6QKb0hR8u1sDvCDR9q2oS5dvhYWXjYiqTWi
	 3KE0GgJgpBZrKJpoAWTbhMNpaWidVjtaCkVvoREp6yYXdieRHf069ZWyexNcHkWlUUJsn
	 AVHksE4bV989wPya/hd3jYZGbQGU+bSy8vEx0NpF1TA8jDDkzqJl9VFkarDYXKMK7RA==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370168;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=O1AN54V7huZbHMQ0BdAMoBoFhAPukpa9B3zzHWTLrpg=;
	b=3rN1VBRPbEZDhLTyf06jZqFK3t8AgjzREfvIrm1sMR8IwVhacXLeK+3PcSYYvEtaixAS
	 Vljjs31Yuc177g6wVFGjiUveLndt4hI5WObeACg3RtjrarfUbaDW92vGl6X8w6aridVDl
	 /W+piFimm/tn41HHvATez4Glubz1A0HYRwXmNcVNUtbTdBg8R39RS+qbjvZ6e7BoNOMUX
	 Ack8NLA98tICbqhpyQbUMUL8wPCZCdp1I+MDf20ABOMdbGBE3WsHEI7bldncm0Upz1bZP
	 R62vK4nevbQaKS8A/Yn/onq/hn8UBZhVanup6jdXOPc6MbD42w9r5tjbOO+Ay5YWBwg==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB8A5606A335
	for <soc@lists.linux.dev>; Fri,  4 Dec 2026 07:42:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix)
	id 53B281F00933; Fri,  4 Dec 2026 07:42:48 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.72
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1796370168;
	b=g3AU6S27H3jUa0ShKWEP8BEUBa4ErdwbvL/nzfcyn4ZryuIclz+B5/jyEO5JLt7n6kvs
	 vW0Mbv3O9WEjWi0l+DbT/SaQ51ddrQuvdrPGMEBsbARYL1b76dwdGJAVhax35DHyTspYw
	 fo0udgWc/HjOToPvmpgc89NBsGyvapjG6vzIYkFcf08gxJ564cmsi3/XV/uIUI6q/F1KX
	 u8VmPbRAMyqL3cKNl8Inn7B3qybDxW9z+V8eosYorkYN77BhmcRLEPJGp2tVqZbP8YrBK
	 CpBACiv+YslctJow4tetFlMOnwFPInObrr0N+qEZr1+5LK06yCmr8xBjZWZZf+dghdw==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796370168;
	h=DMARC-Filter:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=O1AN54V7huZbHMQ0BdAMoBoFhAPukpa9B3zzHWTLrpg=;
	b=BwgzqQcgovBij/FvIfLZtDuj8ZP5Fc17Y405+EojC34C+2OIhy7bI9+vk22oWlwmloQj
	 5FztO4wOtjrkXs9e3GiHPyXEfzL5BdNMmK7aijIvfIRkUQ/5XLbX7gMc4nuilkIPiRwBD
	 G1v22oOl0lGBPPTtY05+jXhbFkiVIi1pU+X0IVbjhsYdRiCZLgiTdSLY+ErzkEhrbBFrc
	 9omzyL+vTIa7PDelawRFpPszwAQzMHviHcNb/hMOnQ2N1Ub1cricRK3eAL1ZoDhXBYRfc
	 +UhoSaEtXwpoL1VcFyEwDofqblGMYhrLgb5hRTrORgv2cWm2yTvP7zQIZV8WqebBwhQ==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dmarc=none header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.72
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazon11023072.outbound.protection.outlook.com [40.107.44.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7AEDD1F00935;
	Fri,  4 Dec 2026 07:42:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 7AEDD1F00935
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=cixtech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fvnnx8t77NtVQgukr+URAXynkC6PmMlPGwUiO/Q+eG32YMJ4zgvdHr6FMZ9pz14JsxYOlkVTJTA0m0la5V07FNDp3zkvXdEM93SJWlfe+BVoJevpWHzFTE828xNv7wxuJ8USSnyuogIfZ3lkzOF4Szo/8Vg24clES6aJUSnEIY6CG/4Z4sQNke6p7Ve9Ug+W94/VsV5Sh+I5UOpZess2qxD4ldolMSkQhKdBy1MNzAusUYikt5HVca73+rY/YFf8xHAh7LCvTexvehOFeVg7mtg1vaEgDaqNsENpGSnjwsZxA+/SL0QAnK2fJejQ1rIpmgpCMzuSUhd4I+SYp4qGaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O1AN54V7huZbHMQ0BdAMoBoFhAPukpa9B3zzHWTLrpg=;
 b=xJ+Vp0qya9qDSZELEiTCiYuIX2FnvZ04PjhPB8TEtDNdERx4Wlg7xfscHM6LIVgQJquDIxg1Ybyjn5qsM8JG+moo0/nGutPjogedzWKtD1xt3JxefOqOic6l69wPCkxdfjopao8/jz1UgFMeLEHyOATZjk0U99dIjO33UupTyWeVigHB2RjomNPRIOu+07WitQaei2z+xFJ44HyiC4q7all/3rtxPWRvaif/fd699TYgx+f0RKyquT+LNPqtwnTKnb/909UJ5uFJmDGqBbuf/0J9dNpnPO5BzGtgrHNV9EGbdSdFzIl0PbgkOrv5ZyJyrVdT6Ki2L0kLXwPICYIUSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 222.71.101.198) smtp.rcpttodomain=cixtech.com smtp.mailfrom=cixtech.com;
 dmarc=bestguesspass action=none header.from=cixtech.com; dkim=none (message
 not signed); arc=none (0)
Received: from SG2PR06CA0232.apcprd06.prod.outlook.com (2603:1096:4:c8::8) by
 PUZPR06MB6067.apcprd06.prod.outlook.com (2603:1096:301:115::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.7; Fri, 4 Dec 2026
 07:42:43 +0000
Received: from SG1PEPF000082E3.apcprd02.prod.outlook.com
 (2603:1096:4:c8:cafe::7b) by SG2PR06CA0232.outlook.office365.com
 (2603:1096:4:c8::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 07:42:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 222.71.101.198) smtp.mailfrom=cixtech.com; dkim=none (message not signed)
 header.d=none;dmarc=bestguesspass action=none header.from=cixtech.com;
Received-SPF: Pass (protection.outlook.com: domain of cixtech.com designates
 222.71.101.198 as permitted sender) receiver=protection.outlook.com;
 client-ip=222.71.101.198; helo=smtprelay.cixcomputing.com; pr=C
Received: from smtprelay.cixcomputing.com (222.71.101.198) by
 SG1PEPF000082E3.mail.protection.outlook.com (10.167.240.6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 07:42:42 +0000
Received: from gary-System-Product-Name (unknown [172.16.66.27])
	by smtprelay.cixcomputing.com (Postfix) with ESMTPSA id 658B340920E8;
	Fri,  4 Dec 2026 15:42:42 +0800 (CST)
Date: Fri, 4 Dec 2026 15:42:42 +0800
From: Gary Yang <gary.yang@cixtech.com>
To: soc@kernel.org, arm@kernel.org, soc@lists.linux.dev
Cc: Fugang Duan <fugang.duan@cixtech.com>,
	linux-arm-kernel@lists.infradead.org,
	cix-kernel-upstream@cixtech.com
Subject: [GIT PULL] CIX dts changes for v7.5-rc1
Message-ID: <20261204074242.GA512659@gary-System-Product-Name>
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SG1PEPF000082E3:EE_|PUZPR06MB6067:EE_
X-MS-Office365-Filtering-Correlation-Id: a9ea00e8-5e23-4b05-b023-08df51da2e45
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|18002099003|10067099003|56012099006|261022105027099003|261028144727099003|261102123227099003|261021121427099003|261026140227099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	tuFxsu+1qT6Km+ZtPVolPaBoE9OoPL+ivUO6rwlBz9IpCBwIVp9yeojYVx6XWZSvDWdvQDDGsKci91nHv6Fgd/dbEXJE19es/KEmPot00KuIWyRXzgoq8NYx0243CVttQepdemHzRqmfaEsBk1nQjCq7mZn790enfAjMKIFW4d2Qu8hGw6qzSgc5Y9jcSLgLb2LaUe1nwnF3GF4R/0Y1nuxyz3gki2Nr6m9pgZdnikPRk8/bBLBwfZLONr9pPXYR5FMdTohzivl4c5v8ynGYPFXTz4OqHo5revV4GcI+qKhtyHZsJ8oqZc6wWBhgEP34EnxEvuHLsV1U/2nmIF4NGYZHQ6kjtFQXq9XgD+jAmrLxkCF3SwsvkUzgRAjxszHnMuzG2XHPe3IVbkwjqPOOkOKs7YpLUCEsQLFpd8/8BXX38CoB6EuYZdbxOSO1wZhs72DRtHk6UG9wxLdKkGOtP/fNJJh2SBzTtIjyRW0ilA2u6eRefPB3KDqFB+IBUfQbPuSbOMkBtT6+qnUhrYt2nkktbMXhvR31BVD4CYB2Fbf1zYVnYa/y+ZAcFnBT3sbTCoK+hk95nSnA3cOu6oR1no9qUoZQ1evQY1ADt3/szZHcBaSRfXynk9vO+N02d5/wisGY/4nq2TFdD3Tg8GpIWJrGTQnkswU/dBZ4FVmEYNbM7iu+5TDgrhDxGqxNafHB90Ml7ixofGP0wW0JRorXFQ==
X-Forefront-Antispam-Report:
	CIP:222.71.101.198;CTRY:CN;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:smtprelay.cixcomputing.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(18002099003)(10067099003)(56012099006)(261022105027099003)(261028144727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261021123027099003)(261009223027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	N8HL+A+LIP8Rhcuw7MMB9twgv8ImkqW6iTMKiiVvDeA6r4/MAdQkVeHVLE5s61lsgRlB0vHPqXvNpSejqOeK8ZsTACxtdOyYfp2xo1xYBpfGyEuU7viklfGpOhnPAOuWt0ndaNZb9DVUcdj1Shp/toMVLx4VAdNYcwg6FfkPQGxK6ES2hM7EHjZQ47ZvL5iIRcHCgxdEn0xSG5yv4ngW/giU49NLPvb0uyDdGP105aE/FV5Xz97jQHugBET2nxPBxYWF3K3s7wpM5wye78pe2UHcvH3mMwSAUj7QqeyePYm+Nqmvs1j+mOHOMGtfGWp785q8WxJLrS/CaxyeKw5lbSa2DoJnw+IhKYXutoQWDt04MSQd0YXAh+aP8Ixj05I7vPpjblIIHVeYuFRifDsWi3GoFQENfHA5PJksDdsWxTr+vXgFG3OgNvtbz6Nzp+S+
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 07:42:42.9245
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a9ea00e8-5e23-4b05-b023-08df51da2e45
X-MS-Exchange-CrossTenant-Id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0409f77a-e53d-4d23-943e-ccade7cb4811;Ip=[222.71.101.198];Helo=[smtprelay.cixcomputing.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SG1PEPF000082E3.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PUZPR06MB6067

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://github.com/cixtech/linux-mainline.git tags/cix-dt-v7.5-rc1

for you to fetch changes up to 2e0b451c1659139f5daf7780beabc1d7748696f8:

  arm64: dts: cix: Add Sky1 DP PHY node (2026-11-20 16:21:09 +0800)

----------------------------------------------------------------
dt: add DP PHY node and fix PCIe RCSU addresses

----------------------------------------------------------------
Jianfeng Liu (1):
      arm64: dts: cix: sky1: fix RCSU strap/status reg of pcie_x2_rc node

Luo Liu (1):
      arm64: dts: cix: Add Sky1 DP PHY node

 arch/arm64/boot/dts/cix/sky1-orion-o6.dts |  4 ++++
 arch/arm64/boot/dts/cix/sky1.dtsi         | 14 ++++++++++++--
 2 files changed, 16 insertions(+), 2 deletions(-)
