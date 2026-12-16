Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797412985;
	b=08oO0GajXVkQascFVHgDNd7axEbG0VQE93KsRh4/7G20n9+WmmQqDfSYjDYLF/qkRQZm
	 c92fW0pV4cnhr0OAk8V0MSqYEwv5sBymetM5dK+kJRlEhTBWZyW+fsu2p09132OaosOUN
	 iyuZyRFpkiuejKEsUyXFNSAK1nfSXakPrTxrwfg5ks2bB5R24E9gVqj17tibDZ7+PfHTL
	 sUVnOaEbGUqj6bGPHa9M87fRTQ1YmYGp1MEtDpeX6t+NGYwSqxuO0aMAH9mN2Xh3F0vsR
	 oKsE06eVqACKpDWsfRwP1r4ZUqg6wmvzx9nV7Zm+xSvgaTEBFSxEC+l21QbmaXUImVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412985;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=W1LM+Ht30emISB8tJFqpE+7ATuu+7jD2MJV4XOYTsYs=;
	b=RCRZSFSyIkpvo1x7r04I9C3CULk/IUNMxWHtGCciukZAgo6379LoUHb03JByxsC8kpe6
	 e2HaXBbF7wxw+6BOclbiVu8LAD09I1D7vZOvPfz66DYMJPXfQIxJ2izYxjZBkqyGM1iTK
	 SyBHdW/OZMhhS4XqFKFZ3TC1D4MDEp+7bGWU0+CEUi6OOpwKm+V0psvlc+dYNgU3ZODe7
	 d9ieBmnrT2C2aDu6uvVD05Wv/aageQtAM/GDkC6nD05nRc5buERgnAi9QgDcMWKGO1BOD
	 irq4eCIeOWPNA7C1tR5zfxPXi+Un9v85Q/GrMVkdlTPS9Q5DCJYXXnQ5DJ7ruCKAKTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ASSkZQ78;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97A24606A326
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 09:23:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ASSkZQ78
Received: by smtp.kernel.org (Postfix)
	id 895DF1F0156A; Wed, 16 Dec 2026 09:23:05 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797412985;
	b=riID9WKwzC3dymZej7uk0QoIw69TgCOxoZzMAv813em70ynwIOM5JQobYR91rJDz3OJQ
	 GfJ53wdmvINLs4FS1TAKqvTx1IxDqvMt2/iruXT4nkTC8J6e43BLz1JYJL7wxuaaJUxqf
	 WLTdgKiCPZNl/hl1/8PlL3pNmsvsysGN/+feLC14J3rgRPOOoaUQ7c5XQ6V8dJC5NQXe/
	 Ityi3bh/RF1NalGvib2++q83kVCjlUsfCWiVvRMPvzLYZ+2UcKXUzWkLXCVaHyhMmQR/U
	 LfSlhlRXWs+xduIxt3Ueq/2uhROxbADpgwanTIlYn7q47IDs82rLb2FTRIL+YO7Tg8Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797412985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=W1LM+Ht30emISB8tJFqpE+7ATuu+7jD2MJV4XOYTsYs=;
	b=DBepd0HhBMtLSq6eJn1W18TEhGarRv7jvfGCoTB7sx8qhvxZWEGJzF0Dqf02oegH2vae
	 y+M6GI6FyVFBxNDLlrRYJv+7o1AW71juLEY1OcTFw4w3F3FtDzLdFHJyXlxmrHhyeNKPI
	 lt7LkU2SGi7ojbmwKrggOHzkAMFQB/hV+va2268gzX/gigHPBoBxM4kKNB4DrBMYbddTq
	 2brtXs1FpOuXV0zINcjXy7TlSnwQzOK9VG1MkMT2xI6IYIFFLVEoH7/FdoqZdjMA+3QJm
	 ELIFUKPpDy/J6C/oMsv78a0piOzWgqWw9IJtyupw7S8iu8gIO9g/sYVj67K14st5U7A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ASSkZQ78;
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 97D981F01562
	for <soc@kernel.org>; Wed, 16 Dec 2026 09:23:04 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ASSkZQ78
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 97D981F01562
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f01f296937so13481155ad.3
        for <soc@kernel.org>; Wed, 16 Dec 2026 01:23:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797412984; x=1798017784; darn=kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W1LM+Ht30emISB8tJFqpE+7ATuu+7jD2MJV4XOYTsYs=;
        b=ASSkZQ783K8XcBo8tHYRDbj+1gWzHkWSnLQRaJLI9WUwsdX77AJf1HPzNK/FEJK0Z0
         Ke8WULgDoYrydCbpLjT7QLAEtJOTkmYbNMvEptcD0KzUtSvCRLi6/ARlQLwQ9zEsbngW
         ZRajnPIaspYRXXLzL5AN3zVvhoMX0gPSxlLdnwRrTF1s6IdV9yo5yzVkyGmjDEDaeRp8
         9Nr/n18exZwdv9vAYInGa+hD5ySksrW5Eyon+AVlKMXhDvkVwloFplb4Tk/AZS8rvKQ1
         OtjJdiFE6K9qyoA9wq5xNIMdKbuIeFIYAk6AUONEmDn6Ni+naTmYtSokyMxyXvM5Ekub
         qRxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797412984; x=1798017784;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W1LM+Ht30emISB8tJFqpE+7ATuu+7jD2MJV4XOYTsYs=;
        b=jUajNRdS6G+ZlInhTS24szwbvxR+H32+4rRPHKnUBJ/iO761qsTKPNgxAiRVAr8HKr
         rF3P2HKvVCFrstL7mZWL3RAj2w65atp24CFsHl8QJNKrNRXSeclunHKxGKJ0QUR1V0z7
         MaTRQqw1eS3Mn1DXZGs6eDCzxjYSgXaOZp09rk1luVeM1BMrEazaolqyYv3dh0NGSMTr
         TU81Faqn2IoZIwYRP/fWqkmhDMF+QBRIakPqVNDavfLghD4lCSHcI2gQISMtTa2/FVlK
         9ACj1/lf+zBOQ5lsY72bKshG8YwL4fooKGb/85vvr/a4UoQsOIbNtjMSeA1nhXJJc9ax
         p7Eg==
X-Forwarded-Encrypted: i=1; AL+hErFUKb3loAiAV+UlkbXaowukOTX63OMdCMd5hCex+kWydSggzRpI/y+LeSsxOKeK7ncvM58=@kernel.org
X-Gm-Message-State: AB4q+uGo0kVI1KGTngDTNlKcOE169zhLRa2ZYtKqxfMgPvEjo6UoU3hk
	SXmovx0p59Tth7F6fUYWaLBHuUFrtTSzmGG/2r0BO/2ztvlIaMLZBaK6
X-Gm-Gg: AZFdTZd8hAeRZHYc8P6Ur9ku5eS5HBQeu9jYruxW3144ncXBcFq5jSNR5YY4Bx3LTD5
	NVzRGJkKF3iZzLobRGZXJ9aysTDL3vWXZ9vOFrDYrHTQu4KLOCWgT1d41j48S0DoimGi/sxkCHF
	bD05qmGqYK2UhwFH0f9LD2l85psFdqFT2bhfYM9qqxo54vq/raRs2psyVDWYZZzMxJTuokwy6dN
	m/CpWzlzqxwGDUvVXeU9Z0SjodJtNSwYsavMIXX7J5Z0vQYS0/H/pkwQILfPrUg+fGOPX+9Q4J+
	Gu2fr7mc9sFZD4UmUlpdiVjjaX1vN9HH2NjELMYehLTquOiPIW15A9J1NtAGg6qhLbUJaotEeUa
	Eprq2umJE/wll3PJzKnBLVmmutxB0X8XRpwEZiAn3osJdAmyzFB/ilWUYiDH5iJ0X7WV3zisQzB
	BaZ6p9bu1gUAl2O98+US72BMOTVc+hUPTxLHpLzZQ966KDQ8YrKGSzOhuDfg0crS2mNw6K0PRXO
	WE5CROjSokmeZr7xAgc3jgRlhqknbPZMMA3M2sPvQFbBljqjU+9WimrNKYeRM4smTdLHqEpSi18
	jnsnFpVlimJw07U0wjMgWFmy8qyKphLhUff8gqCeiKGtrZ94AuZnB5pcsjrW
X-Received: by 2002:a17:903:3c67:b0:2f1:3a0e:e66a with SMTP id d9443c01a7336-2f51ffce729mr17058095ad.61.1797412983581;
        Wed, 16 Dec 2026 01:23:03 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.131.22])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28e39sm40993995ad.23.2026.12.16.01.22.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:23:03 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Cc: Lee Jones <lee@kernel.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
	Benjamin Larsson <benjamin.larsson@genexis.eu>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	soc@kernel.org,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v4] soc: airoha: Add EN7581 GPIO system controller provider
Date: Wed, 16 Dec 2026 17:22:44 +0800
Message-ID: <20261216092244.125599-1-shanshanzhang711@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The EN7581 GPIO system controller is described as a generic syscon and
simple-mfd device. Its pinctrl child fetches the regmap of the parent
DT node with device_node_to_regmap(), which creates a generic sleeping
syscon regmap on the first miss instead of returning -EPROBE_DEFER.
The PWM controller binding defines a second child of the same node, and
the driver fetches the regmap from its parent device node the same way.
Child probe order therefore determines the regmap lock type.

The IRQ core holds the raw interrupt descriptor lock and then calls the
GPIO irq_chip callbacks. Those callbacks use regmap update, clear and
write helpers, so the access path is:

  raw desc->lock
    -> airoha_irq_unmask()/airoha_irq_mask()/airoha_irq_ack()
      -> regmap helpers
        -> generic syscon regmap lock

The pinctrl GPIO IRQ callbacks run in atomic context, but the generic
syscon regmap uses a sleeping lock under PREEMPT_RT. Creating the raw
regmap only in the pinctrl probe is not robust: any child can create
the generic regmap first, in which case
of_syscon_register_regmap() fails with -EEXIST.

Add a dedicated SoC provider driver and register a raw-spinlock regmap
before the pinctrl and PWM platform drivers probe. The simple-mfd
children are created at arch_initcall_sync time and both child drivers
use module_platform_driver(), which registers at device_initcall level.
This provider is registered at subsys_initcall level with
subsys_platform_driver(), so the shared raw regmap is published before
a child driver can create a generic regmap for the same node. A plain
builtin_platform_driver() registration would happen at device_initcall
level as well, and the built-in initcall order follows the
drivers/Makefile link order,
where pinctrl/ comes before soc/, so the pinctrl driver would probe
first and publish the sleeping regmap.

PROBE_FORCE_SYNCHRONOUS keeps the probe out of the asynchronous probe
workqueue. The probe only maps MMIO and registers the regmap, so it
never returns -EPROBE_DEFER.

Map the register window with devm_ioremap() rather than
devm_ioremap_resource(), like of_syscon_register() does with of_iomap().
devm_ioremap_resource() would take an exclusive request_mem_region() on
the whole window and lock out any future DT child whose reg falls
within it with -EBUSY, which is not the semantics of the generic syscon
this node claims to be.

The driver is built-in only and suppresses bind attributes on purpose:
of_syscon_register_regmap() publishes the regmap in the global syscon
list and has no unregister counterpart, so an unbind after publication
would free the regmap through devres while the syscon list still
references it. The registration is the last operation in probe, so no
failure path can release a published regmap.

Make PINCTRL_AIROHA default y on ARM64 ARCH_AIROHA so that Airoha
arm64 platforms get their pin controller without extra configuration,
as requested during review. imply is a weak select: the implied child
drivers with satisfied dependencies then default to y and can still be
turned off by hand, so AN7581/AN7563/AN7583 default y on arm64, while
the EN7523/EN7528 entries depend on 32-bit arm/ECONET and stay n there.
The provider keeps its own default y for ARM64 ARCH_AIROHA, which is
why the select from the EN7581 pinctrl is no longer needed.

Keep the generic syscon DT ABI by accepting any reg window of at least
one 32-bit register and deriving max_register from its actual size
instead of requiring exactly 0xc0 bytes.

This was found by static analysis; no runtime trace is available and no
EN7581 hardware was available for runtime testing. The provider,
pinctrl-airoha, pinctrl-an7581 and pwm-airoha objects were built with
COMPILE_TEST=y and CONFIG_PREEMPT_RT=y under W=1 without warnings, and
checkpatch.pl --strict is clean.

Fixes: 1c8ace2d0725 ("pinctrl: airoha: Add support for EN7581 SoC")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v4:
- Start a new thread instead of replying to v3, as requested by Lee
  Jones.
- Remove Suggested-by: Uwe Kleine-König's review only asked to drop
  <linux/mod_devicetable.h>; the provider design was not his suggestion.
- Drop the pinctrl->sysctl select and make PINCTRL_AIROHA default y on
  ARM64 ARCH_AIROHA, as suggested by Linus Walleij.
- Use subsys_platform_driver() instead of a manual subsys_initcall
  registration, as suggested by Linus Walleij.
- Use devm_ioremap() instead of devm_ioremap_resource() to keep the
  generic syscon no-reservation mapping semantics.
- Drop MODULE_DEVICE_TABLE() and the MODULE_* macros from the built-in
  only driver.
- Drop Cc: stable: the fix uses subsys_platform_driver(), which only
  exists since v7.4; older trees need a manual subsys_initcall variant
  for a backport, so only Fixes: carries the reference.
- Add drivers/soc/airoha/ to the Airoha MAINTAINERS entry.
- Explain why the provider cannot be unbound and why a plain
  builtin_platform_driver() would publish the sleeping regmap first, as
  asked by Linus Walleij.

Link: https://lore.kernel.org/all/20261211051729.542007-1-shanshanzhang711@gmail.com/
Link: https://lore.kernel.org/all/axnG1S3C390grrCm@monoceros/
---
 MAINTAINERS                                   |  1 +
 drivers/pinctrl/airoha/Kconfig                |  1 +
 drivers/soc/Kconfig                           |  1 +
 drivers/soc/Makefile                          |  1 +
 drivers/soc/airoha/Kconfig                    | 13 +++
 drivers/soc/airoha/Makefile                   |  3 +
 .../soc/airoha/airoha-en7581-gpio-sysctl.c    | 87 +++++++++++++++++++
 7 files changed, 107 insertions(+)
 create mode 100644 drivers/soc/airoha/Kconfig
 create mode 100644 drivers/soc/airoha/Makefile
 create mode 100644 drivers/soc/airoha/airoha-en7581-gpio-sysctl.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 0382e6e5f600..575fcae7b32e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2584,6 +2584,7 @@ L:	linux-mediatek@lists.infradead.org (moderated for non-subscribers)
 S:	Odd Fixes
 F:	arch/arm/boot/dts/airoha/
 F:	arch/arm64/boot/dts/airoha/
+F:	drivers/soc/airoha/
 
 ARM/Allwinner SoC Clock Support
 M:	Emilio López <emilio@elopez.com.ar>
diff --git a/drivers/pinctrl/airoha/Kconfig b/drivers/pinctrl/airoha/Kconfig
index 0f0986c81219..09f213dc7e26 100644
--- a/drivers/pinctrl/airoha/Kconfig
+++ b/drivers/pinctrl/airoha/Kconfig
@@ -6,6 +6,7 @@ config PINCTRL_AIROHA
 	tristate "Airoha pin control"
 	depends on OF
 	depends on ARCH_AIROHA || ECONET || COMPILE_TEST
+	default ARM64 && ARCH_AIROHA
 	select PINMUX
 	select GENERIC_PINCONF
 	select GENERIC_PINCTRL_GROUPS
diff --git a/drivers/soc/Kconfig b/drivers/soc/Kconfig
index 483cbdcae153..46f8d227dd48 100644
--- a/drivers/soc/Kconfig
+++ b/drivers/soc/Kconfig
@@ -1,6 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0-only
 menu "SOC (System On Chip) specific Drivers"
 
+source "drivers/soc/airoha/Kconfig"
 source "drivers/soc/amlogic/Kconfig"
 source "drivers/soc/apple/Kconfig"
 source "drivers/soc/aspeed/Kconfig"
diff --git a/drivers/soc/Makefile b/drivers/soc/Makefile
index 5a3efd68355c..a71f59b69b22 100644
--- a/drivers/soc/Makefile
+++ b/drivers/soc/Makefile
@@ -3,6 +3,7 @@
 # Makefile for the Linux Kernel SOC specific device drivers.
 #
 
+obj-y				+= airoha/
 obj-y				+= apple/
 obj-y				+= aspeed/
 obj-$(CONFIG_ARCH_AT91)		+= atmel/
diff --git a/drivers/soc/airoha/Kconfig b/drivers/soc/airoha/Kconfig
new file mode 100644
index 000000000000..587f805026fa
--- /dev/null
+++ b/drivers/soc/airoha/Kconfig
@@ -0,0 +1,13 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+config AIROHA_EN7581_SYSCTL
+	bool "Airoha EN7581 GPIO system controller"
+	depends on OF && HAS_IOMEM && ((ARM64 && ARCH_AIROHA) || COMPILE_TEST)
+	select MFD_SYSCON
+	select REGMAP_MMIO
+	default ARM64 && ARCH_AIROHA
+	help
+	  Register the EN7581 GPIO system controller as a regmap provider
+	  before the pinctrl and PWM child drivers probe. The shared regmap
+	  uses a raw spinlock so it can also be reached from GPIO interrupt
+	  callbacks on PREEMPT_RT kernels.
diff --git a/drivers/soc/airoha/Makefile b/drivers/soc/airoha/Makefile
new file mode 100644
index 000000000000..eecf06ec20de
--- /dev/null
+++ b/drivers/soc/airoha/Makefile
@@ -0,0 +1,3 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+obj-$(CONFIG_AIROHA_EN7581_SYSCTL) += airoha-en7581-gpio-sysctl.o
diff --git a/drivers/soc/airoha/airoha-en7581-gpio-sysctl.c b/drivers/soc/airoha/airoha-en7581-gpio-sysctl.c
new file mode 100644
index 000000000000..ca062244aab8
--- /dev/null
+++ b/drivers/soc/airoha/airoha-en7581-gpio-sysctl.c
@@ -0,0 +1,87 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Airoha EN7581 GPIO system controller
+ *
+ * Copyright (C) 2026 ShanShanZhang <shanshanzhang711@gmail.com>
+ */
+
+#include <linux/init.h>
+#include <linux/io.h>
+#include <linux/ioport.h>
+#include <linux/mfd/syscon.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+
+static int airoha_en7581_gpio_sysctl_probe(struct platform_device *pdev)
+{
+	const struct resource *res;
+	struct regmap *regmap;
+	void __iomem *base;
+	resource_size_t size;
+
+	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
+	if (!res)
+		return -EINVAL;
+
+	size = resource_size(res);
+	if (size < sizeof(u32))
+		return -EINVAL;
+
+	/*
+	 * Use devm_ioremap() instead of devm_ioremap_resource() so, like
+	 * of_syscon_register(), no exclusive request_mem_region() is taken
+	 * and future DT children within this window are not locked out.
+	 */
+	base = devm_ioremap(&pdev->dev, res->start, size);
+	if (!base)
+		return -ENOMEM;
+
+	const struct regmap_config config = {
+		.name = "airoha-gpio-sysctl",
+		.reg_bits = 32,
+		.reg_stride = 4,
+		.val_bits = 32,
+		.max_register = size - sizeof(u32),
+		.max_register_is_0 = size == sizeof(u32),
+		.fast_io = true,
+		.use_raw_spinlock = true,
+	};
+
+	regmap = devm_regmap_init_mmio(&pdev->dev, base, &config);
+	if (IS_ERR(regmap))
+		return PTR_ERR(regmap);
+
+	/*
+	 * The pinctrl and PWM children fetch the parent regmap. Registering
+	 * it here makes the lock type independent of child probe order and
+	 * lets the GPIO interrupt callbacks run on PREEMPT_RT.
+	 */
+	return of_syscon_register_regmap(pdev->dev.of_node, regmap);
+}
+
+static const struct of_device_id airoha_en7581_gpio_sysctl_of_match[] = {
+	{ .compatible = "airoha,en7581-gpio-sysctl" },
+	{ }
+};
+
+static struct platform_driver airoha_en7581_gpio_sysctl_driver = {
+	.probe = airoha_en7581_gpio_sysctl_probe,
+	.driver = {
+		.name = "airoha-en7581-gpio-sysctl",
+		.probe_type = PROBE_FORCE_SYNCHRONOUS,
+		.of_match_table = airoha_en7581_gpio_sysctl_of_match,
+		.suppress_bind_attrs = true,
+	},
+};
+
+/*
+ * The simple-mfd children are created at arch_initcall_sync time and their
+ * drivers register at device_initcall level. Register this provider at
+ * subsys_initcall level so the raw regmap is published before any child
+ * driver can call device_node_to_regmap() and create a sleeping generic
+ * regmap for the same node. PROBE_FORCE_SYNCHRONOUS keeps the probe out of
+ * the asynchronous probe workqueue; the probe only maps MMIO and registers
+ * the regmap, so it never returns -EPROBE_DEFER.
+ */
+subsys_platform_driver(airoha_en7581_gpio_sysctl_driver);
-- 
2.43.0

