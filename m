Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797412962;
	b=10MNs42fynMdA3EB5znJFjFBBsV8vQUWor+labE6oDhbge3bsL3FKghMMxhSMYtsVWg5
	 BMxL9krsRKGTe7rGuW9ZTPDb/XxRVlXHUuN6c/LLj1mO5YZuUtn59YRooDxerAqg/wiYj
	 gTe5UaoOZLnC/hu2g70HHVBb9FeoHl/1JLh1248FoiSg2jFeHauP9+X/qS40zU4Td41Gi
	 qUOMvtly45IU4eoXJxTcNYfMcE4Jqxf6Kk0RM7Icr1JGSL4KrXY9i10zqXxwgRHIGOjQL
	 JhB/L1E76OOUUtZ7p/w5Qp1yIcXqLSkygxDCLC9H/Md5LuTgmIfUn1QLuiHsrP6b3jQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412962;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=W1LM+Ht30emISB8tJFqpE+7ATuu+7jD2MJV4XOYTsYs=;
	b=akmO+j3yshFIA7HIirQUMdN6fuK92bCDH0JYLmLl+kWHGxEqJxab0U/PqUWJ5V2LL9EY
	 cE1nJB1owZtfyqWlFDKQgJiGaDcVQ+IO00gOXrfaueVXLQtCzoFRdv13T1IFtGmQhzEZY
	 XOwMuEkdVp2cm/4CXlapi9l+CC7P0m9VSvGG9JKDhbNNGAhhqoUTRiRCPSmakdbxoYg5o
	 JVAoV8YuUF+/OeV562HsyOG4m0Obi99ukpjuLS2ZQ/QeUbxRu7Sn3bXda+NrwtkG6Q7q6
	 t9TiYTc3dcGaX159T1juKbteAZcEUG8VFYPAiM9OHqkgjtAfi/RewNiUgjf0LGMriOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WAyodn0u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9C19606A321
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 09:22:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WAyodn0u
Received: by smtp.kernel.org (Postfix)
	id BB4521F01567; Wed, 16 Dec 2026 09:22:42 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797412962;
	b=b2FY989RvKDhnB7IYaIkB98ZVpWOSvog+j1DEnpANZMrcXemtbr2s9Z9rOVB7pqdFP1g
	 Bq9Rt1Y7WPW2+ow9MOcjTrkAqRWgbvMq9c5FRoiJJ8Zspra1Ff+OUF4OObYU89xJL0fGV
	 fm3v91SKZ9Rm4tbAUbOvsh5A/89NWJfF6bo1mLVvvQP5kcaDFJoviq+fQHbB9XbH+0HPS
	 e+zrtxRAfxHUu+9OzqKL5gRu08zwd2ypuRG1JuTVQtRuduNj07oCfbr3okT7dLI9GWKrT
	 bLIdbmTV46W7BvcKMr8VnORsm3poIn/022RDzU76pNMfnYKGkMXhfQjm44BqJCyZbOg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797412962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=W1LM+Ht30emISB8tJFqpE+7ATuu+7jD2MJV4XOYTsYs=;
	b=EmeltCV/FoxNo0eKq2NYKYo9F9QxwmJODoE88xlnVx96IPl0busypgIdcTb5Iz4mDqG5
	 Fve9Ic9OxXvTJEiE+zCy4v9uCIg+gdfbkIJOGeuI5J8Ui3hO/JOm9b9DzRyj6vgdkm2pr
	 tF4t4N9IO6SAtF1KG8xlzySic6GO7Z5JAZT32js6qvD3P9JzL2tLF5XbLKik67yPgV+bV
	 t8p9/B+fsrK/L2NmEl7k+RkHITQUKYmlitCQIEjhT9yXMdRz3/s9EAbnH+AHDgSFJRi5k
	 RZxEi05TplfG1+U00KCOfSgKbWb7tL9T422/s5WnceT2vDxXz3yYbqhfj35TVtZ+E1A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WAyodn0u;
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BFB881F00936
	for <soc@kernel.org>; Wed, 16 Dec 2026 09:22:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WAyodn0u
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org BFB881F00936
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce170fb9dd4so1073364a12.1
        for <soc@kernel.org>; Wed, 16 Dec 2026 01:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797412961; x=1798017761; darn=kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W1LM+Ht30emISB8tJFqpE+7ATuu+7jD2MJV4XOYTsYs=;
        b=WAyodn0ujg1t//nV8CeHfOFj2FOfvNbQoRzF5eOvlBguDkbS+NBwSBYSMPfAGjgd1u
         bQifQXkhIz/1t4HSR9LdzOiOVHheYYJ6zz7h+vZhat03bpm5NSXRW2eRLj26Qvi9brl6
         uCT26jVfOle+S3BpNa3tvHbDWZuegbEyTQ6LqN/ZIMwhV10RwyLML5c5OKfNYK6VS0ue
         UA6LabQOsV/E523A66ZYjUfd9li07L8pEUlSaWXZOfZ6ajIDYNHBF66Sd6Y7Vb7vn7Nf
         NRp0PgP8SUX+00G6UAg3zDFsrbSVQf/DKz5iJdNvsxHbdbuTWhuB0NjbWeTh5sfhV6mi
         a7Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797412961; x=1798017761;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W1LM+Ht30emISB8tJFqpE+7ATuu+7jD2MJV4XOYTsYs=;
        b=HgWbwEsZIXAvZ0SA4YlM80wAaj2zvLCeZ8YFSiC6r1eEsYYIQOjSSR+HqF6gMLjtD3
         Ljyme/9LHUPQ3Cf+4AKir+wjMnl+KSinfqk2/UueVaKTQDlwdHQdEFrF8BFivk8BQMT2
         U3b6FTZrCKB91NgdL43QcFmLrzGPBoNf4B93QzkYHjiVXMT6JocGaABiikkzCiJnfv0J
         dZJ3ucLj+5sLRzshZGtcP1GJfZGCUxjYgOQ2acbPuvK/qI8xX5S6C3NjR4qjNRdbHfq6
         F/XV+R2gEox/wzRu43ujqiKfOrIJQSL36zdjFvS7lMvI4je8EGHp2rqAaMARgkgXHAoq
         HJAA==
X-Forwarded-Encrypted: i=1; AL+hErFw4FroLgK7VqN+ISc7CE4OVSXZEiplU8mcybn44ltH2QwLoe3aDB34MPC8tghILJO7Vfs=@kernel.org
X-Gm-Message-State: AB4q+uF/9hFcA2q+fOcdPYFuPjGehcEPtTA/eI38p8rsIpGqh7dBKLxh
	uJQaBlhdiYv3x2Yhg1cU+XfNClHh0bsgD3GM3pgU1GMnohVAYNHA3ti0
X-Gm-Gg: AZFdTZe7JYGS8I0sRS+wAerb64+gras8+o0pg7HORiODYELoSvyUyVjg8HgqNwIb12z
	deJt/XkG4U3ujlOHCUfc0Ebs+qi8DydufQsVeeQelVOLeN6xli2ovfqpkooVHj08RUHAw0OOC/N
	OvADsLdxfELq8ZyORJsFrPh8G5AGkStFqC4x8HcKkP8HUTyKWO7M1JAkk3NOdewjUjG1a+2OSP6
	Hiw/UDStGk9hieKUThFTpwwQelrU/NEgWalH8kOz8ABSVJQH5gO2nuB6f6aQZJr4r+DiWpxVy7i
	eTu4bCgdcRX6nyhqtDIcm+YeAf5IboO0prKIS5BTHOmKQiH8Hh0tFQcHzitNMW9NAagvFE22siv
	dEIJudwP5nnTjqKkvSQW4DcO6KZtGXwUHBZV0hR3hZAo/EYOt6mD+cTj0tLOVnSqmAEQEqjEcMa
	Zu2X4ZMT5gRnkoWZtJMJdPT+222UD3G/NrbH6uM+0zf2l+iZlsGnhMyhOhHO9Y+axxcLO4noPWs
	FSKlZ/1AFmRTj/hke1VRctNAYOp9u2vTlec+dpwdt1OmcDqsyij8njKgZiwspPIZ09lDor22yPo
	/1q1Y23G2R+YXnKzqFGt2RohG4NiGmR891pqQklK6pfcBwbDzZCvyCOLmlUx
X-Received: by 2002:a05:6372:4587:b0:41d:e6f9:1d5c with SMTP id adf61e73a8af0-42831cc94f5mr2206546637.64.1797412960937;
        Wed, 16 Dec 2026 01:22:40 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.131.22])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8c3e9sm2039755a12.24.2026.12.16.01.22.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:22:40 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: shanshanzhang711@gmail.com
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
	linux-rt-devel@lists.linux.dev
Subject: [PATCH v4] soc: airoha: Add EN7581 GPIO system controller provider
Date: Wed, 16 Dec 2026 17:22:22 +0800
Message-ID: <20261216092222.125513-1-shanshanzhang711@gmail.com>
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

