Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796633970;
	b=QiiWiOypWzBG6KcE7GsiLp31i2MD91umF1CkwQ/yNDav5OP5vidM04MBYat1DR/wSHsf
	 B5RuMVsI0xYLrJJRGiQ713bdLk7RBBYLXiB9IhgAMhpWfuaRXFsDN5KghiCA8bdTbSoEo
	 MOCgZnsECQhVG+6LuLQevYlJrKLBaKjvsIPEXXbAMtL3UZ52Nfa7HXuYr73morT9Pb3vy
	 Q0SKeMIk+VR9eb8+glXwLNT9oS3gnf32IvwzGXgkQqr1Z3ct1VRu0OLjpOQdcIoEaSbUW
	 C0+3HOZtN2mvwx5pJar1dnm1rJGUu0qyn9tSEv+Fqt3hTm+QQ97iUi/AEpJiCo1Q2rQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633970;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UgE6zwf0ftUwSY23NTLY6nnhJ7gCQSEcQZWIuVjKfgM=;
	b=RvtRxkcTZ0T1mZpD+ooa2p4pKUqOEWeusc/WtdHt+4gQ3ZE382PuCPnf0sF1AD96zgDH
	 klx441Ec1OcF1zwOMECgk7N+l08qChJ5DyatrhHm0uxCCxI1xhJj2BfVNqqd1J9ifyVe2
	 YjQBlFa+W/2dN42fqkDoJqwPNUH8MNdx9SDI+TEr6RkXjOBf6eqC67Jvqxi6NfKDgDDQo
	 7IPHdIA7tslimCxFomktyD/3gXZLTeGQPsoZQyXlwvybQvlkC45g66nfmGZKkE7+yQrL7
	 pMJnGNdtfVqjiuD7g71Sw1rzIrVoKHcMGHNlOtzB1P02VKYA4M64FHs1MoCJbbKutGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="omXB/thI";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1B97606A338
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 08:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=omXB/thI
Received: by smtp.kernel.org (Postfix)
	id C0FF41F00A07; Mon,  7 Dec 2026 08:59:29 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796633969;
	b=NABDMITeqNTA8rM5wPE2Dvwt8/XDUkBMniJG0YIapC5ZNxkXq0+KZ45GWh1Ut4kbfG55
	 yNMi8PDloquIMx9lo3uQyVyyTcv8TVKslm+hsmYiEKJnCNrFL0GAn0wgsAk33GkpjqAYZ
	 pZAlaf3DWKLKnP5c5AbKrhuG2brBxSsj4emQpaJn0pxnnurw7ERGWvqsk4BeYPrivDDon
	 /tHViePxrBMZi/X3L5UDF5RTd/ssm1bs5So4jhtchJeY3PCla0q/SjNr92+aPEBM23yuM
	 RqF6mYBvCAgKwUx4K762OUnnhRk9j8A1QFn77DmTDV1tkEttlVQPbVED5AigW6PXxbQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796633969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UgE6zwf0ftUwSY23NTLY6nnhJ7gCQSEcQZWIuVjKfgM=;
	b=n+UkCZlkLxWsO58798uW5Fu5WL7KW/kGpenw6XSzj7IhzaIW1stjIvd11oINZF7OO2wu
	 /9Qb3WHEbMfai6xSmdgpQLVuEdVrZItASVNJlyU97VHyjeYB3sTy9OwMt8uPeuUHu+dOm
	 mSK12wzgKO5SOTjaZMJKL78xUdwR36N7+aM5tkL8gr9rIjFJPk6ZBc20DFOH18YLb98Kd
	 VdWlNtPwjmtHn2WOmrWDlvx7QCHCCZxNSVdOKD24uIGquLQ+4nDxzkMmkH155TkVvyVgO
	 HVcOBpVMNP+lw41SJI2TZVgwsjRRrxBqztrue2F1cbp44RrYQt16xnESZRWTMMPuh+g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="omXB/thI";
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A8A161F00A22
	for <soc@kernel.org>; Mon,  7 Dec 2026 08:59:27 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=omXB/thI
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org A8A161F00A22
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so1688059f8f.3
        for <soc@kernel.org>; Mon, 07 Dec 2026 00:59:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1796633966; x=1797238766; darn=kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UgE6zwf0ftUwSY23NTLY6nnhJ7gCQSEcQZWIuVjKfgM=;
        b=omXB/thIQ3lYRFjMoXTm6a7UGFj62ATxVq9/HFXegFyrqhXN7NPKQxAx75aE3iYB1n
         EfHCcKLpWkKatPiBu+AIb1a+Gn6OOtsmJB8VrHrAq0Yx9R+27rqt8cfiIlvUFMZ1deE2
         FL9J8nS7R71ultn6GY9K4BynvmJSgjRIKNhGLKtOqNvqoMM7gx1UvyMVpGh0DEE3j5rf
         LJtafdJr2+ClaboKY+jo29MkMiqEqiIpEaBCUTOjj6MIMu4zT9NVwCjLHMa164MqYmCL
         K2aKn8RCTk/NLcnpbERIZN2irsF/lVMJQmdESmvBeYgWFwsfeM4gnevrjnOq/tk3ms/v
         prGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633966; x=1797238766;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UgE6zwf0ftUwSY23NTLY6nnhJ7gCQSEcQZWIuVjKfgM=;
        b=ebdQGb3/fe9KBXY0OmVYqrBl0uMkVbqH5tEhYj7YqHQKp6cSeS68gj8dnh9RqIhUay
         vwAGaedYPUCgMeodrCBnR0uvcEeU/oAmQppm8cm+SQ4htl1GRwBQ/mKDPLRBQKkprIvr
         Yq8qPSp8R3ZFiETm0fB2UM/Kfdr6mOn+HC3H0k/N7NXEbS4oc4/yTqKQqERMYhjC0fTz
         AdkwJuU6cUMaIvRD9e1q4WK799LDbHMYGbyx5LmLc9nSqJkWfTJbw83hzhuP0Lc43f0r
         GNX7T+5gUhjypQa2h0Pug298YVjb4H/CxoccCpI0gI24gYQEtfbLVDWMcbQ9qNF4l5zP
         Qhjw==
X-Forwarded-Encrypted: i=1; AL+hErHiTE+fORZw5/jkNCi4dKZubf+Pcz88JplR+gZj7OGBDGUBu4PFZzCB0JFjpsz/ymwMCS0=@kernel.org
X-Gm-Message-State: APuU4Z92uaPgvWEEAyW0gqbMMCVdEUqD4nVDun3/TdeattBVcge2hBdo
	UAihJQdty+zTgE6qrlwierzWIdndF8HjCYtbOWOkbedd6/5mEQ+c4FfzhPQ8yaUbaek=
X-Gm-Gg: AZFdTZcYbiC/sJIZ6nZugrouv6HXQZ4IPFfMnv8hmgJPl+s3W2BSoeYXPIqUYSdlQYY
	nSJ1cZwArnO/GNMpY+xS0D2YbmI6+R0a75bHyyK93y2sblXWshbpnz/FH6F+dBnxZXoLhWOCmGE
	p0jQT/gfjygwhafCPXYNDVshjRkqTWBW7xnl2N8G5V9otOpeoF4uaq09+Ru+2i0pAzbnwTKtu6D
	8LekAfwHlBHxs/wpwIxl7h8KlwvPUK7bNcQ70/EVPQ4wmiYSqLghWkqZdpoRvLikgpjXtE1EXNQ
	gO5J8F52wlDuuIgWhFi2ExQIscVy1yKpN1VD8YvC1wclcQiPMSsQcsATIOwBg4w0d+dIIuW5jiT
	l/9D2dcPKGehEJy3KYccpZj6a54KSuVHS7jqmN1VuYFt0QCRMrrS56IP7MTCv8zcisKLc7fjTzX
	a3OtjPsjzdK+f2nrfBySTl4g26+D63C1kpwgJkV5tI9fDVNuWpnPhmn7vgxAeM7uNDpZMFfFwBy
	RtWuPQDCA38H3nLNDwH+uXrm4zuoE+gAhRssFsvS6FZelcG6xR8wmsSxazZqbkyenmit93TTupi
	s/GaP2CqRncyawlNDJkT8y4qAmZzhRmbHP5aLT4d97Fx7SQslj6xQPFuL1kW
X-Received: by 2002:a05:600c:45c3:b0:4a3:59c9:a744 with SMTP id 5b1f17b1804b1-4bbeb876ff4mr182651845e9.7.1796633966166;
        Mon, 07 Dec 2026 00:59:26 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm22505161f8f.54.2026.12.07.00.59.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:59:25 -0800 (PST)
From: Andrew Gaylard <ag@ffroot.co.za>
To: Qin Jian <qinjian@cqplus1.com>,
	Qin Jian <qinjian@sunmedia.com.cn>,
	soc@kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	Andrew Gaylard <ag@ffroot.co.za>
Subject: [PATCH v6 6/6] ARM: configs: sp7021: fix defaults and enable existing device drivers
Date: Mon,  7 Dec 2026 10:58:48 +0200
Message-ID: <20261207085848.397481-7-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207085848.397481-1-ag@ffroot.co.za>
References: <20261207085848.397481-1-ag@ffroot.co.za>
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

The LTPP3G2 is based on a SP7021 and has a Cortex-A7 CPU, Ethernet,
eMMC, SPI, EEPROM via I2C via GPIO, watchdog, RTC, NVMEM, and LEDs.

Apply these settings:
- ARM_ERRATA_814220=y   # needed for Cortex-A7
- CGROUPS=y
  CGROUP_SCHED=y
  MEMCG=y
  NET=y
  UNIX=y
  INET=y
  NETDEVICES=y
  SECURITY=y
  SECURITY_NETWORK=y    # needed to boot the shipped rootfs

Enable these drivers:
- SP7021_EMAC
- SPI_SUNPLUS_SP7021
- I2C_GPIO
- EEPROM_AT24
- MMC_SUNPLUS
- SUNPLUS_WATCHDOG
- RTC_DRV_SUNPLUS
- NVMEM_SUNPLUS_OCOTP
- LEDS_GPIO

Acked-by: Qin Jian <qinjian@cqplus1.com>
Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 arch/arm/configs/sp7021_defconfig | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/arch/arm/configs/sp7021_defconfig b/arch/arm/configs/sp7021_defconfig
index ec723401b440..bd4ddf5f607f 100644
--- a/arch/arm/configs/sp7021_defconfig
+++ b/arch/arm/configs/sp7021_defconfig
@@ -5,6 +5,9 @@ CONFIG_PREEMPT=y
 CONFIG_IKCONFIG=y
 CONFIG_IKCONFIG_PROC=y
 CONFIG_LOG_BUF_SHIFT=14
+CONFIG_CGROUPS=y
+CONFIG_MEMCG=y
+CONFIG_CGROUP_SCHED=y
 # CONFIG_RD_GZIP is not set
 # CONFIG_RD_BZIP2 is not set
 # CONFIG_RD_LZMA is not set
@@ -15,6 +18,7 @@ CONFIG_CC_OPTIMIZE_FOR_SIZE=y
 CONFIG_PERF_EVENTS=y
 CONFIG_ARCH_SUNPLUS=y
 # CONFIG_VDSO is not set
+CONFIG_ARM_ERRATA_814220=y
 CONFIG_SMP=y
 CONFIG_THUMB2_KERNEL=y
 CONFIG_ARCH_FORCE_MAX_ORDER=11
@@ -24,20 +28,44 @@ CONFIG_MODULES=y
 CONFIG_MODULE_UNLOAD=y
 CONFIG_MODVERSIONS=y
 # CONFIG_CORE_DUMP_DEFAULT_ELF_HEADERS is not set
+CONFIG_NET=y
+CONFIG_UNIX=y
+CONFIG_INET=y
 CONFIG_UEVENT_HELPER=y
 CONFIG_UEVENT_HELPER_PATH="/sbin/hotplug"
 CONFIG_DEVTMPFS=y
 CONFIG_DEVTMPFS_MOUNT=y
 CONFIG_BLK_DEV_LOOP=y
+CONFIG_NETDEVICES=y
+CONFIG_SP7021_EMAC=y
 CONFIG_INPUT_SPARSEKMAP=y
 CONFIG_INPUT_EVDEV=y
 # CONFIG_INPUT_KEYBOARD is not set
 # CONFIG_INPUT_MOUSE is not set
 # CONFIG_LEGACY_PTYS is not set
 # CONFIG_HW_RANDOM is not set
+CONFIG_I2C=y
+CONFIG_I2C_CHARDEV=y
+CONFIG_I2C_GPIO=y
+CONFIG_SPI=y
+CONFIG_SPI_SUNPLUS_SP7021=y
 # CONFIG_HWMON is not set
+CONFIG_WATCHDOG=y
+CONFIG_WATCHDOG_SYSFS=y
+CONFIG_SUNPLUS_WATCHDOG=y
+CONFIG_MMC=y
+CONFIG_MMC_SUNPLUS=y
+CONFIG_NEW_LEDS=y
+CONFIG_LEDS_CLASS=y
+CONFIG_LEDS_GPIO=y
+CONFIG_LEDS_TRIGGERS=y
+CONFIG_LEDS_TRIGGER_HEARTBEAT=y
+CONFIG_RTC_CLASS=y
+CONFIG_RTC_DRV_SUNPLUS=y
 # CONFIG_IOMMU_SUPPORT is not set
 CONFIG_RESET_CONTROLLER=y
+CONFIG_EEPROM_AT24=y
+CONFIG_NVMEM_SUNPLUS_OCOTP=y
 CONFIG_EXT4_FS=y
 # CONFIG_DNOTIFY is not set
 CONFIG_FANOTIFY=y
@@ -51,6 +79,8 @@ CONFIG_NLS_CODEPAGE_437=y
 CONFIG_NLS_ASCII=y
 CONFIG_NLS_ISO8859_1=y
 CONFIG_NLS_UTF8=y
+CONFIG_SECURITY=y
+CONFIG_SECURITY_NETWORK=y
 CONFIG_PRINTK_TIME=y
 CONFIG_DYNAMIC_DEBUG=y
 CONFIG_MAGIC_SYSRQ=y
-- 
2.53.0

