Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796593615;
	b=rDZDpKMzxpDeusikli0AqCtn/9cWjh7WV96Bs4vEUdX4zzO4c0WKVZgmYPGqWKAf++S1
	 9UmIWdXWePkhSO4TG5Mjv5MxwwHMh2KoHIZgsLsuqpE2HhmS1hLY80fDMyNtSz7mk2xyz
	 RHnjHFv5c83/4b4dePRUfWHht+hn6v/0wJdbXIke/n0vlbaoUcZYqnt0aT/WmlHN8oztK
	 95nzLq+Imj5uMkX6p509mTuTrskCl76ZR58yAvoJhyFMH9gX/cDS4yNOuDbzFMY6J+Y+F
	 FZcudaST0RjgJo7u+Hfs7x+lvbaIsEUuhQ+moiSiJPsgJ6naob4sugvfKwkCH/Be4ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796593615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UXxN/HszkbFhotOftOmSacMmz+l8w2x8nWFN4tIRl9A=;
	b=c/XVXy57pg1wq3/9Bzqpuu9B6gDXZpQOXV5dw3yUZlUVKPl9FxBjvKocSyfv6SuxR0TT
	 4um3s5A5Oe8FcGSTQclutnLVrcZZ5cppx6l98M+qW71HBHrurP9WiiVLdQDq3ONc2EYVJ
	 Vg58WwAQ0YJHsp9ClO/yOnw8Ty33AsNFJTJgUOaPvqIrmu9HxKOB6lMJR7uW1GQ1NEg4j
	 lkT7PxkoqNaK1nGsV7lhOXANrvv03KW3492Tu9St/Z8+hGxQqaZ4lKcI0pIP9jgIeSnI7
	 4UzYgImhbOOijM8WWDplbKspdLfKx5tgYrL5swVO3my3c5C1cXHfdkmBvM7uQBDcqXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m7yYRigA;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 394FE606A321
	for <soc@lists.linux.dev>; Sun,  6 Dec 2026 21:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 394FE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m7yYRigA
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-36a6ce64b95so1266563eec.1
        for <soc@lists.linux.dev>; Sun, 06 Dec 2026 13:46:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796593614; x=1797198414; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UXxN/HszkbFhotOftOmSacMmz+l8w2x8nWFN4tIRl9A=;
        b=m7yYRigArimEO2IdQTOb4llPsP8FD5+CTHYY+vHzHp5AlKJ7TdWjfJT+aH7LgOO+fC
         JLTH5G0sGRg2aZQMojrQfKsOL8yBknRzew7Gz43fHX/V+nYmeXwmb3JcscJgTwcWCf30
         DVQ6SY1tBjNucmzawkiDkVKM5mJz7MM5D/GN/IsALNfNqx/39SBuOzCn1Y/98n1juOCk
         0RsQsYLVZjqpJ+B2YL6iPB2qMEuQer9aKUq+WHV56rFVunwUiijWmnscwQDmpfZlzrNw
         Z0JR/fKkCF8HpcNlhzq3uIk6RNOgMGECYipFxurtYZheELligxRCImN8x+hIRf4YWXTz
         HqvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796593614; x=1797198414;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UXxN/HszkbFhotOftOmSacMmz+l8w2x8nWFN4tIRl9A=;
        b=s9aOzgEWjtdH6xshwaNJCddqO0cjfULOhKb5qdwv/1DOPTQetNJGMLJy7wxAfVC73g
         BUpv9puD9yg1CuHIQyMNojLniMpT27mrI2dkahOi8fsPFJaBjYBbmIpodNwYu5TTtg2P
         wXG+C/UB7Fh9WNLtgIz1eNffKGPXggDBcaTgqfQ/IsNlmRK1IGf/H7Td7xqqhfLylf/3
         9WG1xXNhcZKL/hR10/Kd4Kiv+D+Soc6IugPcSW13rkG4y01L+NZJs1fTmNQdOJqF3lsQ
         uqLfAsVTRw/6Gbzvt+vFib8I/6+Mnd0WF4WSag3AZ/kr5WgIHG6mUxlWJWBjPsO/bWuD
         EWvQ==
X-Forwarded-Encrypted: i=1; AL+hErGuubMe/AIw+RiGLz5TY7e2RVh6fT4stRuMenSOzaTa5LR9gyXXnQB9MtBnTR/uEYF1DZ0=@lists.linux.dev
X-Gm-Message-State: AB4q+uEUQGv+a2AoVFQZrUmUtWWlLpOc9Abv2e6JgcsmcV1+4remr3C6
	mRdaT0PBOLqmRM3v6IfIzB2RhYwBQlmr8kFr4YR+d8ZOA8Na/RexxAYZ
X-Gm-Gg: AZFdTZf/VT823yLuRlSQeyjYr5aBTzP02gwFfKtLPK3F08hGNSzO474VzoAjLKbvMA1
	rrdZEkcIfDT7cpDvE248r3euQWQrVstE3SYuKuTekMauvhXPBl3ReFVs76dzYeGIUBnYzbS1t6q
	I9q4t/br7MQ/XJFWs13INGpDb2EE4jXUMQ40uOGVmmjfnSb823aM/ZqEVoeWKShk7fT4SIfce//
	OkkwTjbb2jZJ3tRMjqb99emlGvq/vuXdWx54WozZdJOCVUmAgeImGgVfuJN6FUNH35r7z5pukGb
	tjYT9tdtANHAzwOSq6f9EzPB0F3wfpnpJR6VEL+m5EgeWyUmHhVGsGkkohytjdxcVuNI/rV1B1V
	rrC/Uzh6ZiDxEEbFyXTJ8oT3LK/j1a3SBl5WLEk25VvXl7suYiQqbNrF2Lv2eOq41vnon4On70d
	b7EP1oE34p7UOBZLZ/lAG595XGVJckXVTRKE0tvBmtWAIhBQyMe8LWjQ98RfgSUkXIp6a7eagSV
	ra2odYE2ExHU8quD/P+fpbneTRgqPl75LjIC8iUqfHxwHz2LiuC2GdY4Y6EZtIMlB4oIWds/+QO
	llHSMc6ogAoqk7RYPuxEcpZ0TuSPr7OAYpMQ34vBBj6IrDcBi0IhW9O2pqFJ14hoBVe6DyEdMKi
	vDG0Rd9otEkfCBVv/coF9ATiMzd5rqxhmW15Qgqu01jFt2lziDNNJTej9ZYe26kS4Mr397pGU9x
	hnUKCCdI1kM7ORoXHY2/7Pada4wuqNgExrimsvfcTu
X-Received: by 2002:a05:7300:104:b0:385:3595:5e87 with SMTP id 5a478bee46e88-38752154100mr8705940eec.16.1796593614160;
        Sun, 06 Dec 2026 13:46:54 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm35597431eec.8.2026.12.06.13.46.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:46:53 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	soc@lists.linux.dev,
	linux-gpio@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Viresh Kumar <vireshk@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Subject: [PATCH] pinctrl: spear: replace GPLv2 license headers with SPDX-License-Identifier
Date: Sun,  6 Dec 2026 13:46:46 -0800
Message-ID: <20261206214649.216303-1-enelsonmoore@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Many files in drivers/pinctrl/spear contain GPLv2 boilerplate text in
their header comments. Replace this text with SPDX-License-Identifier
comments.

These changes were largely scripted.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 drivers/pinctrl/spear/pinctrl-plgpio.c    | 5 +----
 drivers/pinctrl/spear/pinctrl-spear.c     | 5 +----
 drivers/pinctrl/spear/pinctrl-spear.h     | 5 +----
 drivers/pinctrl/spear/pinctrl-spear1310.c | 5 +----
 drivers/pinctrl/spear/pinctrl-spear1340.c | 5 +----
 drivers/pinctrl/spear/pinctrl-spear300.c  | 5 +----
 drivers/pinctrl/spear/pinctrl-spear310.c  | 5 +----
 drivers/pinctrl/spear/pinctrl-spear320.c  | 5 +----
 drivers/pinctrl/spear/pinctrl-spear3xx.c  | 5 +----
 drivers/pinctrl/spear/pinctrl-spear3xx.h  | 5 +----
 10 files changed, 10 insertions(+), 40 deletions(-)

diff --git a/drivers/pinctrl/spear/pinctrl-plgpio.c b/drivers/pinctrl/spear/pinctrl-plgpio.c
index b5fc76e114be..a83e2afc5702 100644
--- a/drivers/pinctrl/spear/pinctrl-plgpio.c
+++ b/drivers/pinctrl/spear/pinctrl-plgpio.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * SPEAr platform PLGPIO driver
  *
  * Copyright (C) 2012 ST Microelectronics
  * Viresh Kumar <viresh.kumar@linaro.org>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/clk.h>
diff --git a/drivers/pinctrl/spear/pinctrl-spear.c b/drivers/pinctrl/spear/pinctrl-spear.c
index b1c3080de75f..6a7eed65c49e 100644
--- a/drivers/pinctrl/spear/pinctrl-spear.c
+++ b/drivers/pinctrl/spear/pinctrl-spear.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Driver for the ST Microelectronics SPEAr pinmux
  *
@@ -7,10 +8,6 @@
  * Inspired from:
  * - U300 Pinctl drivers
  * - Tegra Pinctl drivers
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/err.h>
diff --git a/drivers/pinctrl/spear/pinctrl-spear.h b/drivers/pinctrl/spear/pinctrl-spear.h
index 63a0b5ea56ef..51aa11965981 100644
--- a/drivers/pinctrl/spear/pinctrl-spear.h
+++ b/drivers/pinctrl/spear/pinctrl-spear.h
@@ -1,12 +1,9 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
  * Driver header file for the ST Microelectronics SPEAr pinmux
  *
  * Copyright (C) 2012 ST Microelectronics
  * Viresh Kumar <vireshk@kernel.org>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #ifndef __PINMUX_SPEAR_H__
diff --git a/drivers/pinctrl/spear/pinctrl-spear1310.c b/drivers/pinctrl/spear/pinctrl-spear1310.c
index 4885648050bf..161c12aecc95 100644
--- a/drivers/pinctrl/spear/pinctrl-spear1310.c
+++ b/drivers/pinctrl/spear/pinctrl-spear1310.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Driver for the ST Microelectronics SPEAr1310 pinmux
  *
  * Copyright (C) 2012 ST Microelectronics
  * Viresh Kumar <vireshk@kernel.org>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/err.h>
diff --git a/drivers/pinctrl/spear/pinctrl-spear1340.c b/drivers/pinctrl/spear/pinctrl-spear1340.c
index f6b681cfe9e8..246a467696aa 100644
--- a/drivers/pinctrl/spear/pinctrl-spear1340.c
+++ b/drivers/pinctrl/spear/pinctrl-spear1340.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Driver for the ST Microelectronics SPEAr1340 pinmux
  *
  * Copyright (C) 2012 ST Microelectronics
  * Viresh Kumar <vireshk@kernel.org>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/err.h>
diff --git a/drivers/pinctrl/spear/pinctrl-spear300.c b/drivers/pinctrl/spear/pinctrl-spear300.c
index 4391185d1e46..8288bad1f3dd 100644
--- a/drivers/pinctrl/spear/pinctrl-spear300.c
+++ b/drivers/pinctrl/spear/pinctrl-spear300.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Driver for the ST Microelectronics SPEAr300 pinmux
  *
  * Copyright (C) 2012 ST Microelectronics
  * Viresh Kumar <vireshk@kernel.org>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/err.h>
diff --git a/drivers/pinctrl/spear/pinctrl-spear310.c b/drivers/pinctrl/spear/pinctrl-spear310.c
index 6418bb666bfb..8d119e9f4c78 100644
--- a/drivers/pinctrl/spear/pinctrl-spear310.c
+++ b/drivers/pinctrl/spear/pinctrl-spear310.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Driver for the ST Microelectronics SPEAr310 pinmux
  *
  * Copyright (C) 2012 ST Microelectronics
  * Viresh Kumar <vireshk@kernel.org>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/err.h>
diff --git a/drivers/pinctrl/spear/pinctrl-spear320.c b/drivers/pinctrl/spear/pinctrl-spear320.c
index 73a208977600..f9f592fc4ab3 100644
--- a/drivers/pinctrl/spear/pinctrl-spear320.c
+++ b/drivers/pinctrl/spear/pinctrl-spear320.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Driver for the ST Microelectronics SPEAr320 pinmux
  *
  * Copyright (C) 2012 ST Microelectronics
  * Viresh Kumar <vireshk@kernel.org>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/err.h>
diff --git a/drivers/pinctrl/spear/pinctrl-spear3xx.c b/drivers/pinctrl/spear/pinctrl-spear3xx.c
index d3119aafe709..29bdca528056 100644
--- a/drivers/pinctrl/spear/pinctrl-spear3xx.c
+++ b/drivers/pinctrl/spear/pinctrl-spear3xx.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Driver for the ST Microelectronics SPEAr3xx pinmux
  *
  * Copyright (C) 2012 ST Microelectronics
  * Viresh Kumar <vireshk@kernel.org>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/pinctrl/pinctrl.h>
diff --git a/drivers/pinctrl/spear/pinctrl-spear3xx.h b/drivers/pinctrl/spear/pinctrl-spear3xx.h
index ce19dcf8f08b..c4437a7ed6a4 100644
--- a/drivers/pinctrl/spear/pinctrl-spear3xx.h
+++ b/drivers/pinctrl/spear/pinctrl-spear3xx.h
@@ -1,12 +1,9 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
  * Header file for the ST Microelectronics SPEAr3xx pinmux
  *
  * Copyright (C) 2012 ST Microelectronics
  * Viresh Kumar <vireshk@kernel.org>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #ifndef __PINMUX_SPEAR3XX_H__
-- 
2.43.0

