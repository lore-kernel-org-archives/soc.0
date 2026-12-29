Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798549451;
	b=eMWVhyeVInnL6eOzdr4I0T8tvJ0sodWU6xLVceJkdjrfyz5RnhMjKVCmSIUe0UAQOk4g
	 X/SyNYLBaEWgv/VyEaUV5V30iDCKwrzT4l/rtH+LHi53kJgw2++BmCWCwpTVRjVozqBfY
	 PjWRPPDtvENSrbS884m6fV93WxdmTziwq7i7M1kR0e7Ko6U0bRzXmgCw6ij+uB3l5oBMy
	 RGpnjBs+3J75H7JiLcR23I/0BZWLmlaGgDFHgqvHF3GIe7Yx9qynUMTCFxMe2diFcOS33
	 FMbq7xvRhuTJPVkLsNTsSjHzYhazcSCoJHCFj6jgkKy1mGakmlvZ/oWd0QOd2Ic/48Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549451;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zwKjRfCZ00QPmQ8tozh3m8nxDBpqZpWQWcMtW7q31qk=;
	b=JOAs2N79t8q7MSRn+o9VP64CdlgIdvIO6gfhDya7o+YiphNplCa2uarggIrN0/R4d4B6
	 OIkhQ0NsF/a9GVf+WcKOAywfpoSMnFZ2a9Gj7drIFdKfz+J2Qk+F8IFw+AHHuWkCLC79W
	 tyFidXQ/r+xxrdJG2bGtfUBOhXO8eeEaLeq8HJCqzqGjFdv2MqKEmFnZyg8uU+2QPfFKl
	 MF2ZjZ2qjmNCEYRQUoUte5gYMcUzTtrtata/TPuhooP9XZJozHnSilVbbKbF9AbbKQ+RR
	 shlI6dC8HCCssFnWlXGq9dwTSGNmIKJ6fG6GwaBAJOVzDwAkJ2a+4zcKc5/2hupWngQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Kmx1bptd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 989E6606A31F
	for <soc@lists.linux.dev>; Tue, 29 Dec 2026 13:04:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Kmx1bptd
Received: by smtp.kernel.org (Postfix)
	id 47D6A1F008B4; Tue, 29 Dec 2026 13:04:11 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798549451;
	b=wZiloDbRt77MHip8JF1rLER0mGQR1s8VuOOzjm1i+PcbsIZpMJXGVQT+m0ZkbXuCuUlh
	 +dQf18xDCusqfJmyU79O0FW4P+CsigmOXvuUU6ne3Eka1R4vXYfY1O8K5KH315Z+CNPGc
	 NVsYVr1dXisSr3d+FkBTYY3DvFxA7f7KuLw4peM22NPXn47ufIAqstTXTBPVVxz2ZFaen
	 HoB8U/iNEoeMFApN+cToUPHmLO96h9Temh0pjnRfxSL9OlrPINMH9zshHXMS/z/69q9hI
	 8frzwIT9MwMbqdZ/FdTei5p4IcEEqaOWjXogD3UVjWmwSZyewBZlVb6+JYTAY/dJB+w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798549451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zwKjRfCZ00QPmQ8tozh3m8nxDBpqZpWQWcMtW7q31qk=;
	b=i77n7ZHAUuc5cdawkMTF0Rk2Vl3Ks1zgrnsaagMWfRSbJEy1t+OOv1PKl4HhFk4Qyo1Z
	 Apo1KEb5l83PGvyDEtMdrVqKz/cuHoXKWKe/o6dJ5FY5ywzprR28jB79PBGBgr0jfa/Ge
	 Wvnkem6LoepQJ9vZ3Nq4Hu6e6PHp+GR0+dpb64lHQ0KMg4omTrhLt/0RDzvKIcNfiEdka
	 thZxvBCTUDmBZaQOcxqIZVFanqocMTnru9grciC51eMZJKi7NpRr0IKsuZ8PJj0fhd9/Z
	 XYNu9R+4toVkmkZS2IPbmCM8pZrm4nC50BlXYBQVt0IzxdUURcnqmvdMK93Il/lK2hg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Kmx1bptd;
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 50D381F00936
	for <soc@kernel.org>; Tue, 29 Dec 2026 13:04:10 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Kmx1bptd
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 50D381F00936
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bb812cb6deso2788723a91.2
        for <soc@kernel.org>; Tue, 29 Dec 2026 05:04:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798549450; x=1799154250; darn=kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zwKjRfCZ00QPmQ8tozh3m8nxDBpqZpWQWcMtW7q31qk=;
        b=Kmx1bptd1h0ttMPg8WaSnFpnKKvs6DR7bwDw6uBrK23aW0Qvbji5jOx+kRssOSte0x
         vd0oxMwXx5aQbGHpg+MoQllgdPTPsMdLPloIlOy402by7uHQ96oRfLwqcMyfHg8dukzC
         zvZkEm73wcbR7uOT66clXBO0kbumFjxjgyzgq6tg+wBGHGB5uYQAC7elw32/GTVu5yUe
         rHUV4tOu98/HtBDJxc3p+skVADLsFFS4PJmYd9f+I3LWvLXSLhtz85Gr3a3mjwZ9OxVA
         Erhozh3EAqTh3CSZF6Wimkb3E7s1gk3QS3CYVzqM76EK6jy8e3g0ABCwmAPhuNG6QnnJ
         W4lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798549450; x=1799154250;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zwKjRfCZ00QPmQ8tozh3m8nxDBpqZpWQWcMtW7q31qk=;
        b=sTfmC+lM9YHOr6Fr6wyveK2ujuwE8+fpLgsxKoF2IRkP87FBuQ7/y5VkycnxK1f4HF
         CsKgaAT+U1nrJujgtKni+2HwaDCaY7+yH832dmTTyfvxtPYOhChFREIvIM9V4WMkcB3p
         CfKDs9kuMLaWsZIAFim0Il5VFsSNhSHb2WuqkzMeQfViAbR9aZdXCZv4Ju189A3w/KWS
         uGAIf6y8wJZ1bJC4nBPKpj4oWTe2sOVYgQL0Y68MToTFv/N/3MpvKRYl8KyYPjgPm+OZ
         SDfV8BAyte2f9FyJC2sELcF2yaUtDt8xvVzV+hjtm3apvaygc5Ul1Krcy9wdzsFp/tAj
         SjJA==
X-Forwarded-Encrypted: i=1; AL+hErEXyf6CNq6R++sM2MS810ph5uy7g1Lpen2GaD+ByI7Kx3KoDpzkWV9ePJkGo5zdpHQLqGo=@kernel.org
X-Gm-Message-State: AB4q+uHnXie8SqUlPplx6np1nOukjP7qPH4WN5nFdeps4CWjvJYlqJnY
	+YwhV/5bxn+AxAuwxBr0NFdyFpl7PwfsQlxJBw/fHr4zp9w9uWpj9h4JPp7pA7xvyk8=
X-Gm-Gg: AZFdTZd/GGD2gNh9uiNFygEUa2gn8UmH0i0/WJYLQydUW63wPzl1TNqGzvEp23u8lKg
	weFrKy9glBwxYpPQ2LWe+tbhWP4lLlV+tn7/pgoXjTisWJ+2IcjGNW5nVXbxivlctdO2bHkv7/i
	gQXcru8+gReSuRathpsQgY9xzOiuCAnclBpZc5Worq8TmD1vydok7UQ/ncbYD3Ovt4sNQCQexjl
	XqrYkqXEHnwlDnW6mQzfQ24DCGXXOeFhIMrR8YGqvbn4R5j5QjuLRJfRX8cUINaZRei2Di0s1C3
	8P0mpz7r1DZr9sm2aq+9HIwj5HBa/h+ZohxEdaUeJeOBIT1sNOMSfOF9/ctU4dBKChsxUdxPGW6
	2z1y3O/IpKD8hbA09+hWU6AWMmBc2wKNy2tXpsaLCYGGYGDICoBlDzO0d1sB0Ler1lkQ9fw/Q4I
	kz+oh3b2Y8eil7GeYUYzh8/SaI57Qe7Mu25QF3K91y799/k4+wnsqJHWPaJLEeJjGDyhjATeDB2
	AmYzgSn/H4gofUKNfnZXofmMPxk74qItvigIWawzSBw3TKx50YipJSWIv9+ruZRleZS+d5Hv6eA
	7beuJIuqpfAs+wgoc2v4BMJXlfBdFdWgLr6grRK6u+LzirRBvbSkxIZc5e/Yz2RYGQG3aOdzJle
	KkmAC
X-Received: by 2002:a17:90a:dfc6:b0:3bc:5374:8085 with SMTP id 98e67ed59e1d1-3bc53748175mr6510013a91.7.1798549449577;
        Tue, 29 Dec 2026 05:04:09 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm26176353a91.15.2026.12.29.05.04.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:04:09 -0800 (PST)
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
Subject: [PATCH v7 6/6] ARM: configs: sp7021: fix defaults and enable existing device drivers
Date: Tue, 29 Dec 2026 15:03:11 +0200
Message-ID: <20261229130311.189856-7-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229130311.189856-1-ag@ffroot.co.za>
References: <20261229130311.189856-1-ag@ffroot.co.za>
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

