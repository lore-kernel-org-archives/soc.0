Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798552327;
	b=JdD451SHJ1wsjOTcclmprgeBzRvDJ681XNnXNEJJOrh5Px1hoPpZrqn0SsfCVP3eDPj3
	 Ebau8H0ASfEgvm4+jeveHbUKFZ1IDZjdZ8TA/FFxzdMcaC+K0LLt4DqHUILtdSUelYssu
	 RKxFhZyXSyKj6FJvoeNvuMgvo2V049xCKNrC8eOWxilxvHRrNTkNTqcTUs+SkqGM5Ln8u
	 y//ys8lKrJQjhku+092ttmpxRdOFPwemetU5diY8uJUh4p/UqcAZK4pMmkKpr+N1Cqkay
	 Q709nRFPEaTTZ06pGjCuobDBBawfEup4pEwubcgyws93EeSGNW51NZldtrdme1lTL6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552327;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zwKjRfCZ00QPmQ8tozh3m8nxDBpqZpWQWcMtW7q31qk=;
	b=LaQx9jl3F093TEl9zDYFjkcwA8h1Ne8a6nlb/6JJGUWhi/j75KkMROWgvxHcJtctxmJE
	 bAkA4MxTtvCpge+yXF8zIsU/H/MAJpiB04okY3fuLkNoZEPzuzPagCPNQjV8j2YP5tZ3g
	 JtGj7m+kM673MQAR3GT9Z5pznBNVf4zlYI84IXpYIVbWQJhWVCLOV8AxikVw6aQbOJt9C
	 CyDJLDQke/ZTzFgFmyjnKRJhjYAdBOMpYNMZt4NyH9WlTx6+dN8eJFLZlxn88HwxeynHI
	 ofNPe7+tMvjfmDsslCA7dcvyNANz3IbkqwLd9a97g+mPtlz+SxW8wISx+XOgVgciSJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GfaF6gdS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 941DE606A31F
	for <soc@lists.linux.dev>; Tue, 29 Dec 2026 13:52:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GfaF6gdS
Received: by smtp.kernel.org (Postfix)
	id 6A4781F000D9; Tue, 29 Dec 2026 13:52:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798552327;
	b=WcMewKzAWA4TCBjQOmiZaMS/JNPS+2YyZY705QVYmedxF/7R3f98rk7rO9fUA9OHusaS
	 wEi3dBvh/wofr8dw63I6f1APKMtguwc7VmU1gjGSivsDuHyqtVRekBXZUTIMyAnZ/unBK
	 s9YOP2CdPAkQNcJIy/IHPmAWKQpp4Qhk7f2ozK7PguvW9dQLCBqZxXU7aTQOE5yc3SP9D
	 8qX3rQ9l4PLkouuKN+QUCT+xkEIFprC12qyp1ugvJeW/ToWfv/tSVscFugBQO9zLyILI0
	 pesHtoEAb2LnjaAeLrI5pteBSfuNa7Vfb5Kehat4fZudh4oG4GggeG2kSey3Y6BHZow==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798552327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zwKjRfCZ00QPmQ8tozh3m8nxDBpqZpWQWcMtW7q31qk=;
	b=nefulzsCT47Ao56ucIT05cUHuF0tEpBwyMivfQF0LNXmGd6FKd2sCzTZ9DUPQKXwThvh
	 TPRldqbfmRMA+UigarqhAyAXeCKVtnR1lD76rFC2M0gazeA6X2ITUBybdG10N7NEUDmNZ
	 lXyOGu9j+YsuJUpwhBrMZG6Ku8fDGIwf0TmqEK+QSi5bPJ+Duvehdy7Pj/aXdmix0N6Vj
	 NByTahnOXAoZNEZevcRFnqtedIDl7lHGqeySEgrvXgQ7csRxcaxKRCB9LljQtyrOZWbID
	 Ii+Np1I66b1AugejIW/XIybRrz5f8VVuJFw1SM8uYtV/DlVOtCtJ38EmzzPmrJUuqMQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GfaF6gdS;
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 249CC1F000DC
	for <soc@kernel.org>; Tue, 29 Dec 2026 13:52:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GfaF6gdS
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 249CC1F000DC
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38ab58f2d41so14835247eec.0
        for <soc@kernel.org>; Tue, 29 Dec 2026 05:52:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798552325; x=1799157125; darn=kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zwKjRfCZ00QPmQ8tozh3m8nxDBpqZpWQWcMtW7q31qk=;
        b=GfaF6gdSTh9BHA2dyvNahXGua8qaYC+5b6z6M6yhKpnYlZG4BjAILKCm7Iv8VWMRTW
         N+zkaIRiJJEWTj2PsYzR4708rsyJmbgi1YaHg/bay+7KcQsoZpxG1+oSVHH6xdCDoxAq
         x3B/76ATsBPKiTXpny4deiMp2jRmeA8cRJNIyQimS97THcfDLbQEktwiwR3Mkh2DoHuc
         6Ah+bFMUA9apGLdAyxKOVNs2+7S9UXI8H8t3pAQBt9lP4L/JVW4WhDvI2W26E7z1KfUX
         HWKfRz6OILexEhMgrynWes0Um90vaGkvPoZgg5dDmOEmTVmyEEdjzS4ycKrUol2GtySy
         pGWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552325; x=1799157125;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zwKjRfCZ00QPmQ8tozh3m8nxDBpqZpWQWcMtW7q31qk=;
        b=nBllyxTU/pUHoT+LZL2ZrkNeH2i7NVl9MM+43WCS8OiQz50poQhpk1VKQGJPbObo9z
         DTT3FrGxLDlLwp3CyFhXBoCxkmmy632jYvbTHm7Vqi3Nmo3xnvGlha9O8hUDpuu7JbTh
         l7AZG4NrNS/LntHNaVN6jkQ8wnrmz2TXOMK+9OyxjdiOIOvDf6Lm2E00yo3vHMXDf6Zt
         EqACp/5Fky8L21LIZZldWaRJt9C2nA3fai0coJFjvs/iwT7izQ5h/eIV1ZgFH6gqVLWF
         fwgDhAE+VSjwRAWfqeQQ5RSj7nONbOYCTGeL1rj/1RM+IY3yRmE9qNO0AqpJPwGdXGhO
         FPzw==
X-Forwarded-Encrypted: i=1; AL+hErEubVZL0walqXIACs1qk5M0jQ17kgrPeB1/u8wKJKwa45bU0tabnI5sHfMDWDDGIIjXMJk=@kernel.org
X-Gm-Message-State: AB4q+uFkReLezi3CSCalclf4VIclGC1hvT5PXG1Ao9cFEdK9Q22CNgCU
	9Wj1Xo6Q4tEvOvuSKaTc9OUXUZj4Mx8hKYzB+MWPM0OD69VmyXRyGiU3MmvOOh7Gfmis5765sUQ
	73bXB3W8=
X-Gm-Gg: AZFdTZfomBEhc/RCCgM1eB1EfBMArwuQ3mODm++hGjBza7MLCa91Q5zle1SEMur+kH6
	+L3m1Hxvj/7rU37zdEUjIu+5flErzR5iambCtWQS9rn6Ya/CtaUkq7qVPO3P/D4ptKaCs99dCn9
	rkkEi/l1bz8tT83axg7rQI7pxXs+tHp/dCKVe4OZy/2zCkjPFPQ4TKNeGxhN8c65KiL/w5KhH2y
	QQbXvG32zkWOvv0B1+/LeS+tJ7K0xOF332s1j6MNbFCwGLDzWRjNojzK7upFEIxJfMj/pNm5akU
	pWoB+RyQJ2/2G2VRJA1NAQA97rhWt0/57gColpiLwNcARcKvqBzDqVTc8ApSXNAcpebkyORmjzh
	GcIipBI2G0qUauZESwltqrFU7nD8HOR2yje6q75IlbpCjZSK1qLVBzwJPFWI+zBL3imcHSPjmp7
	ep9gWkMiFZJnoRUNU0kRgv22nzUjSiZAdXPPZC6piK3JT+dyW+8FLe4i4+LxEvHumeKlKuHFkbs
	w8Zs7ew9aMWRBJw1pvJC1jLkHqiOasWff8uGWcdAEZHWsJ2cRR+21i7H7O5zJ504Q5u9vCct8sc
	YqXRULSlEwpd/fdnMIktbd363bGvBN8i59Y9R2JPb4gHtCNY52WmMiU1z3gh5Har6jLHFAro246
	+0DGW/OQtBxa5vANeuzKVThra2g==
X-Received: by 2002:a05:7300:541:b0:38a:b962:e631 with SMTP id 5a478bee46e88-38b2796e5c4mr33445647eec.28.1798552325320;
        Tue, 29 Dec 2026 05:52:05 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm63428700eec.28.2026.12.29.05.51.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:52:05 -0800 (PST)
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
Subject: [PATCH v8 6/6] ARM: configs: sp7021: fix defaults and enable existing device drivers
Date: Tue, 29 Dec 2026 15:51:07 +0200
Message-ID: <20261229135107.209293-7-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229135107.209293-1-ag@ffroot.co.za>
References: <20261229135107.209293-1-ag@ffroot.co.za>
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
eMMC, SPI, EEPROM via I2C via GPIO, watchdog, RTC, NVMEM, LEDs, and a
buzzer driven by PWM.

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
- PWM_SUNPLUS
- INPUT_PWM_BEEPER

Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 arch/arm/configs/sp7021_defconfig | 34 +++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/arch/arm/configs/sp7021_defconfig b/arch/arm/configs/sp7021_defconfig
index ec723401b440..18e258eec525 100644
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
@@ -24,20 +28,48 @@ CONFIG_MODULES=y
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
+CONFIG_INPUT_MISC=y
+CONFIG_INPUT_PWM_BEEPER=y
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
+CONFIG_PWM=y
+CONFIG_PWM_SUNPLUS=y
 CONFIG_RESET_CONTROLLER=y
+CONFIG_EEPROM_AT24=y
+CONFIG_NVMEM_SUNPLUS_OCOTP=y
 CONFIG_EXT4_FS=y
 # CONFIG_DNOTIFY is not set
 CONFIG_FANOTIFY=y
@@ -51,6 +83,8 @@ CONFIG_NLS_CODEPAGE_437=y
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

