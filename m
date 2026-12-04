Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796390044;
	b=Bh5QldjUahgG/e5GQVFUCWoDYalTz9gQna2R18r53Rjst+2PSkImoU3SpIfv9J/FBFuv
	 Lt2PVDzke3JEYnSyBrQyOPQw4HLkS0Rmz8vC1W6/ywfFmlHgmjMEP59m80l960E+dITx9
	 vmJDQPyAHtXlaD13ANrMnqvnh9UniS23khUbMBaejb9RYFQrEZnGutq8F5/CT8kuKX0ue
	 6h6XWbJW24UAAvtf6QVP9kVYD5BOPDhjVP+eftYSpMPgmKwGCnVbsb1EPkLB8Y25Vstph
	 mk+CVWxxSlkIgX3GTdOpVdaY4VBXJc1vJcFUmw4jGZyQAoEJ9lTOlytJD3slqqSUowg==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390044;
	h=Received:Delivered-To:Received:DMARC-Filter:DKIM-Signature:Received:
	 Received:X-MS-Exchange-Authentication-Results:Received-SPF:Received:
	 Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Content-Language:To:CC:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=2+sraXEVRV9nGfUp+IvFl1+y723iCkFdS8U331hfnFA=;
	b=tNfyIk5zQUSCVrJEBhG1ZXPDquNmfOwINsZaPPJzGKhP86KrWGU25tmXAO7WOvPqzBrm
	 aq+LIj1fOGF94ws2j5kWM2NJexwn5RJLGbeUjsEd451k1sdhzFSM9JIvG826kkAZCu01t
	 1WF99ORKJmUjeGL1KFCNhdIXYXF2wLNMTHX3Jke6W/jhtkQrg9fwOTeF1VrmEs3HByoq5
	 XCVXrR5dNbCsPjbJZIHQdkMWVoJtatJ+yAm2kFqmc8Kgk5EQ9yM4rbb3p3koRMhhLRZyC
	 yJCcE+LJ/qde/aF90ZTTskkVcdQSh/Y59T5yc8tEvRQVrgWFSARcq/1mrUrtLmGrssg==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b="ohjZ/E7H";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D68B2606A322
	for <soc@lists.linux.dev>; Fri,  4 Dec 2026 13:14:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=ohjZ/E7H
Received: by smtp.kernel.org (Postfix)
	id 9D70E1F00897; Fri,  4 Dec 2026 13:14:03 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.9
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1796390043;
	b=SsgesWczEEArqC53cWkh2fsz69TwBNSeLAy+yc0wsTF/GU+MBCZK+Dy0eP12kMKxNn83
	 04j1Gd+hk+aMi02FGfkTax1E1Rr6fGC2F2sLB5TcZdP0hhHn6xklVU+Blvof/Wrmp/9at
	 VbfoHsSGoUcZtu6ISSczgOFma1CrJA4BgjSmEV96+yKtztrpcH4exI6gWICR+1ybJNK6I
	 ACCr0gv9eLh/+7fFfrNBSrSZoR86PjRqYfsMfJRyXgx/FdVyiNk11cCvvk1XtedHNk2nw
	 ctOsxybHDiDVkRs+CWpgQR0BgFw3R3LZ5k+ssbmeMnDFi8ieMkPKfTDdqQrpOx64Vaw==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796390043;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Content-Language:To:
	 CC:From:Subject:Content-Type:Content-Transfer-Encoding:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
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
	bh=2+sraXEVRV9nGfUp+IvFl1+y723iCkFdS8U331hfnFA=;
	b=haTvvVK4Qadq755eH1a5s93lCBuDw7AniVSPGV12scLrmTWpxsOoLxvBkdIFqupLSJJR
	 VmwR8NrYouZqe8goyi3WfgpSMOb/l/oMJGuOaCq/vuNFXL6lsyZbL0ZzFg9n0//X2urH1
	 9rh7DY5UOyVZ80Woz18FnD6ZyPr702N/t3dgZlNuuDzoSsl0lh0sCZDcpMvsIyf0gvVpR
	 QNNNuxCpVmqp+708OmkZW1ypkic1MfN/XgB+T8pbhrdbCVAk1Qq50W61xRQIxSUb7tg5t
	 RWwMfAq8/72vOkGWmqC2v1RviIkxe/oUwyoRJG5H93LDC5HR7wnzlW3vWS9KGKkg3vA==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b="ohjZ/E7H";
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.9
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013009.outbound.protection.outlook.com [40.107.162.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7C1C31F000CE;
	Fri,  4 Dec 2026 13:14:02 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=ohjZ/E7H
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 7C1C31F000CE
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=foss.st.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wA/egazHspCd9jj3s3/XeVwreDYcAQjEx51SltY5vaKwFu0PdDeKvg+k/L+3TVEUvKYNMu6vAQG0fMW7utIdZRRG4EtaYD8At6OMo8xdm3hC4HK6VXo9dnQxi+M4tV0+eJW7Wx3It0p1NyegnYpQWoY/nP2f/tUnnbvILrVkLpssAirrE4wXv/LMptgXVoIYJmpEH0Bgd2hy306LRWCSJF4cbusuqwsjJehqEX0PqwJzyzuKvjeZrxnwKMeX63wzJ7Gbjn8LgG9FqxQNLNdadH8OZ/Ielhz4U+Q3QK6Wps4EtfuKFTeiLmDcEcyRlhxCNgNoJIMGf1K1uioYD0CgUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2+sraXEVRV9nGfUp+IvFl1+y723iCkFdS8U331hfnFA=;
 b=tDt1N2cNATbAlRxDVwTs5jvNKp+lHf0XnOTZDlwEWLNQRbOPiVYnrp+otpUdbTMlgc+KjHrBd6SGO7F/HODeQRNww7kvnyRguDiEB9ypZ6L5i479nsU0mQH70sD9MWGuch8FNo3NhQO7wYvw5lTyH1nflirE3MSnJTwylpLioj+40JINf/E+2hL7pBNtRW06HRzQ9yT8yxJ5BMh2azEjNrBFXjX105AXuHguzC44UPHuCBC5vBEYKc9osJ+NuUJ2ohPT0+2R1xBw1DZOfFVnhZFUOiw0A7LOMiTyJEUJPyTGu0f6xuX4MyQ97ua9Ms0ft4h1yz/O/eqIVWd5IKSlQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=arndb.de smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2+sraXEVRV9nGfUp+IvFl1+y723iCkFdS8U331hfnFA=;
 b=ohjZ/E7H16zk8P4B+3RYxv+EobFtkIpO9+E/Sw7Ezup7ld1qsnloQSdzCEHT+z/Q6LQJJelYB4bFklfWYVRvQvSpnfKAHWw27xPZCG4rlZfrKxXeSWUXTekaoXwrVaNfNDeioGt4iwOhOpjNi5YEHaKo9lRcfuVZkFcdT9OaEB01hn2h4EwnpH2bLqyc3yP97aWRzbaOX33Pf75m6ihZjIqbGf9UXJjt879Z19nZPbFYadRkjqfDBVRTxlMPuQ0iosOj0qzwRUCcJiiUZd8KsC1YJoR8ozmsD2Hun0x30V/GJ7/REdXW+JOFFSz9oGAD+nZa7/fWgYmPM4+DqX44Xg==
Received: from DUZPR01CA0078.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:46a::20) by MA9PR10MB660661.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:250:117::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.7; Fri, 4 Dec 2026
 13:13:57 +0000
Received: from MAD0EPF000008B8.eurprd04.prod.outlook.com
 (2603:10a6:10:46a:cafe::4e) by DUZPR01CA0078.outlook.office365.com
 (2603:10a6:10:46a::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 13:13:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MAD0EPF000008B8.mail.protection.outlook.com (10.167.241.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Fri, 4 Dec 2026 13:13:56 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 14:15:03 +0100
Received: from [10.48.86.79] (10.48.86.79) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 14:13:55 +0100
Message-ID: <eb900fd7-d45a-4dd1-9fa7-cf711e4fd1ac@foss.st.com>
Date: Fri, 4 Dec 2026 14:13:55 +0100
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: arnd Bergmann <arnd@arndb.de>, Kevin Hilman <khilman@baylibre.com>,
	<soc@kernel.org>, <arm@kernel.org>
CC: <alexandre.torgue@foss.st.com>, "linux-stm32@st-md-mailman.stormreply.com"
	<linux-stm32@st-md-mailman.stormreply.com>
From: Alexandre TORGUE <alexandre.torgue@foss.st.com>
Subject: [GIT PULL] STM32 DT changes for v7.5#1
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008B8:EE_|MA9PR10MB660661:EE_
X-MS-Office365-Filtering-Correlation-Id: 1079d8e3-badc-4c49-4979-08df520873f1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|82310400026|1800799024|376014|261022105027099003|261028144727099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261102123227099003|261009223027099003|56012099006|11063799006|10067099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	leVu1hFzjaeYiylqrs4As42dpIytAAc/zK1HAymCG03eRQQLeY/sOoEA7e8umCCFtcCLdO8dg7Gtv8M8MlkE4nkMS81CoR3lYtCRn71XfYKEF9Byl5lXJpJEGYGA5burWvJ8sbkZA4EK1bmSFNDXcJyUOdnWVHfyMPbXOERxdVC5ACexOQZb+/EW8NL6SCydmquhOy8wkEK/wdifJLNbwYGv0TdeU/4srFhb+j0mgSoU+uxsNydwmK6vfMZMMKIY9rRl5oBnbHeXfxPB/VwI07nG7xAFGu7TOTLdrMvFUbWEDPDje74QvaVdB696YcUze8SQyVoQSeet+lowI7AgLNxv27P6dTIrEcb2XH5NMBOJCq0esVq4gCckzQVQjzeU4QF9LkK0NoVjiktTt75r9JuIG5deBo7byHWW17Fs7BYyOoOv5OrNI7rmX+tPWuv5r9+2QAgSXPf1RiajyiEil2qhzsPY2F64JEi81uDSqxHEHz2WqrY7Yb9lB2ez3jc1zQEED0Ah/UuxieJeWIG/9/XK2JuJjsPoCRnzNMcj7XlHPMcGyW2+8YcBf9va8mLWVD3NLsmkA+ECOo3Qx+9t3rnkoagE4r/4LOCnMBnTLRzWF1qzyd7td05qg6fsXCMqnROvwxsqb8OwQY6uGOklu1jUBhpBxQUTZR/Nf3VZjbBkevnW6hHON32UuoBOzC4VjtEVJGeip23M9nMI1FzlEg==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(82310400026)(1800799024)(376014)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006)(10067099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	j+prEoWtcV2nNCrKcOlPa3lX1ui+ZOd4zCsKDBxcSTcFJiycsQLg/D4OGkCgD5c7Cl37Z9uu1X720U1KqBQi2A5u6DWxLqxuRFOR0xamWI8TnkpQ3ax3nqG6GBVpIsZOEDUnhy654hnpy3MygxjtiYeBFXoz5yAA1CfgkRJknPBPlcBkId0WjSzjD7oup8t9GN3a6Bh2wNvNUJaj5gVEQdGfvW/YqaUtqbTJyB7GR70g+mC0hjeBLNxGFEpYHmlQX7WkECYc8PpYTFNlEAcfszw2uNIVnWttPCGBIKpDUzdlJ4rsoLeYTM2rzK3lWyxNJFVr0pEaAASUuaiHRh5BLsLEP0xrgyow8W6JQ1Xc4tHW+2z3obI42HAzAEa5zE1utJ/nN2Z/k2oHIeIHW6IHKA/WJZ7DDyShqGk3GspJXmbfXs5o5McLLKx6Es1Sj3XO
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:13:56.7226
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1079d8e3-badc-4c49-4979-08df520873f1
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008B8.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA9PR10MB660661


Hi ARM SoC maintainers,

Please consider this first round of STM32 DT changes for v7.5 cycle.

Thanks
Alex

The following changes since commit add40017961d3f07b36bad48840aaecf57128150:

   ARM: dts: stm32: Fix STM32MP15xx DHCOM SoM PicoITX overlay application (2026-11-24 16:26:26 +0100)

are available in the Git repository at:

   git://git.kernel.org/pub/scm/linux/kernel/git/atorgue/stm32.git tags/stm32-dt-for-v7.5-1

for you to fetch changes up to be2b11562f8376102c9ec69f7116be873242ba1e:

   arm64: dts: st: add optee interrupt on stm32mp211 (2026-12-04 09:30:59 +0100)

----------------------------------------------------------------
STM32 DT for v7.5, round 1

Highlights:
==========

   - STM32MP13:
     - Use hexadecimal unit addresses for timer nodes.

   - STM32MP15:
     - Add IWDG1 node on stm32mp151 SoC and enable it on ST boards.
     - Move the ARM SMC watchdog to the stm32mp151 SoC and enable it
       on the SCMI boards.
     - Add watchdog0 alias on ST stm32mp1xx boards.
     - Use hexadecimal unit addresses for timer nodes.

   - STM32MP25/23/21:
     - Add IWDG1 and IWDG2 nodes on stm32mp251 and stm32mp231, and
       enable IWDG2 on ST boards.
     - Add ADC nodes on stm32mp251 and stm32mp231, and enable ADC
       on stm32mp257f-ev1.
     - Add VREFINT calibration on stm32mp25 and stm32mp23.
     - Add thermal zones on stm32mp251.
     - Add RCC support for stm32mp21.
     - Add OP-TEE interrupt on stm32mp211.
     - Enable eMMC and add MMC aliases on stm32mp257f-ev1.
     - Remove sdmmc2 pins_b from stm32mp25 and use sdmmc2 pins_a
       on stm32mp257f-dk.
     - Add a delay on the imx335 reset GPIO on stm32mp235f-dk,
       stm32mp257f-ev1 and stm32mp257f-dk.
     - Use hexadecimal unit addresses for timer nodes on stm32mp251.
     - Enable STM32 camera drivers (CSI/DCMIPP) in arm64 defconfig.

     - ENGICAM:
       - Add boot phase tags for the Engicam MicroGEA-STM32MP257D-RMM
         board.

     - DH:
       - Fix white-space style in the stm32mp2xxx-dhcos SoM DT.
       - Convert the GPIO hog to a USB connector Vbus supply on the
         STM32MP15xx DHCOM PicoITX board.
       - Use a hexadecimal reg for timer2 in the stm32mp15xx-dhcom
         overlay.

----------------------------------------------------------------
Alain Volmat (4):
       arm64: dts: st: add delay on imx335 reset gpio on stm32mp257f-dk
       arm64: dts: st: add delay on imx335 reset gpio on stm32mp257f-ev1
       arm64: dts: st: add delay on imx335 reset gpio on stm32mp235f-dk
       arm64: defconfig: enable STM32 camera drivers (CSI/DCMIPP)

Amelie Delaunay (3):
       ARM: dts: stm32: add iwdg1 node on stm32mp151 SoC
       ARM: dts: stm32: enable iwdg1 on stm32mp15x ST boards
       ARM: dts: stm32: enable arm smc watchdog on stm32mp15x scmi boards

Antonio Borneo (4):
       ARM: dts: stm32: move arm smc watchdog to stm32mp151 SoC
       ARM: dts: stm32: add watchdog0 alias on ST stm32mp1xx boards
       arm64: dts: st: add iwdg1 and iwdg2 support to stm32mp231
       arm64: dts: st: enable iwdg2 on stm32mp2xx ST boards

Cheick Traore (1):
       arm64: dts: st: add ADC nodes on stm32mp231

Clément Le Goffic (1):
       arm64: dts: st: add iwdg1 and iwdg2 support to stm32mp251

Dario Binacchi (3):
       arm64: dts: st: add boot phase tags for Engicam MicroGEA-STM32MP257D-RMM
       arm64: dts: st: enable eMMC on stm32mp257f-ev1
       arm64: dts: st: add mmc aliases on stm32mp257f-ev1

Fabrice Gasnier (6):
       ARM: dts: stm32: Use hex timer addresses on stm32mp13
       ARM: dts: stm32: Use hex timer addresses on stm32mp15
       ARM: dts: stm32: use hex reg for timer2 on stm32mp15xx-dhcom-overlay
       arm64: dts: stm32: Use hex timer addresses on stm32mp251
       arm64: dts: st: add ADC nodes on stm32mp251
       arm64: dts: st: add ADC support on stm32mp257f-ev1 board

Gabriel Fernandez (2):
       arm64: dts: st: add RCC support for STM32MP21
       arm64: dts: st: add optee interrupt on stm32mp211

Krzysztof Kozlowski (1):
       arm64: dts: st: Correct white-space style in stm32mp2xxx-dhcos

Marek Vasut (1):
       ARM: dts: stm32: Convert GPIO hog to USB connector Vbus supply on STM32MP15xx DHCOM PicoITX

Mateusz Nowicki (3):
       arm64: dts: st: add thermal zones on stm32mp251
       arm64: dts: st: use sdmmc2 pins_a on stm32mp257f-dk
       arm64: dts: st: remove sdmmc2 pins_b from stm32mp25

Patrice Chotard (2):
       arm64: dts: st: add vrefint calibration on stm32mp23
       arm64: dts: st: add vrefint calibration on stm32mp25

  arch/arm/boot/dts/st/stm32mp131.dtsi                          |  46 +++++++++++++++++++++----------------------
  arch/arm/boot/dts/st/stm32mp135f-dhcor-dhsbc.dts              |   2 +-
  arch/arm/boot/dts/st/stm32mp135f-dk.dts                       |   3 ++-
  arch/arm/boot/dts/st/stm32mp15-scmi.dtsi                      |   4 ++++
  arch/arm/boot/dts/st/stm32mp151.dtsi                          |  62 ++++++++++++++++++++++++++++++++++++----------------------
  arch/arm/boot/dts/st/stm32mp157a-dk1-scmi.dts                 |   9 +++++++++
  arch/arm/boot/dts/st/stm32mp157c-dk2-scmi.dts                 |   9 +++++++++
  arch/arm/boot/dts/st/stm32mp157c-ed1-scmi.dts                 |   9 +++++++++
  arch/arm/boot/dts/st/stm32mp157c-ed1.dts                      |   6 ++++++
  arch/arm/boot/dts/st/stm32mp157c-ev1-scmi.dts                 |   9 +++++++++
  arch/arm/boot/dts/st/stm32mp157c-ev1.dts                      |   2 +-
  arch/arm/boot/dts/st/stm32mp157c-ultra-fly-sbc.dts            |   2 +-
  arch/arm/boot/dts/st/stm32mp157f-dk2-scmi.dtsi                |   7 -------
  arch/arm/boot/dts/st/stm32mp157f-dk2.dts                      |   1 +
  arch/arm/boot/dts/st/stm32mp15xx-dhcom-overlay-panel-dpi.dtsi |   2 +-
  arch/arm/boot/dts/st/stm32mp15xx-dhcom-picoitx.dtsi           |  27 ++++++++++++--------------
  arch/arm/boot/dts/st/stm32mp15xx-dkx.dtsi                     |   8 +++++++-
  arch/arm64/boot/dts/st/stm32mp211.dtsi                        |  97 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++-------------
  arch/arm64/boot/dts/st/stm32mp231.dtsi                        | 136 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
  arch/arm64/boot/dts/st/stm32mp235f-dk.dts                     |  15 ++++++++++++++-
  arch/arm64/boot/dts/st/stm32mp25-pinctrl.dtsi                 |  58 -------------------------------------------------------
  arch/arm64/boot/dts/st/stm32mp251.dtsi                        | 226 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++-----------------------------
  arch/arm64/boot/dts/st/stm32mp257d-engicam-microgea-rmm.dts   |  17 ++++++++++++++++
  arch/arm64/boot/dts/st/stm32mp257f-dk.dts                     |  21 ++++++++++++++++----
  arch/arm64/boot/dts/st/stm32mp257f-ev1.dts                    |  58 +++++++++++++++++++++++++++++++++++++++++++++++++++++--
  arch/arm64/boot/dts/st/stm32mp2xxx-dhcos-som.dtsi             |   2 +-
  arch/arm64/configs/defconfig                                  |   2 ++
  27 files changed, 657 insertions(+), 183 deletions(-)

