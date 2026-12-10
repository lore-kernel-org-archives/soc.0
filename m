Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796946646;
	b=ieYucSg98ki1IoXUO+/hHTarQdlPmGgaHCKPwLlORM3VQh8N6nPTY6Opk4SEaanwojro
	 sX3XufHbK/QQeWg7OE27EKNXDWlR+Ug15is3tk8tYG4oGJCYz3Xli4NTyKIqeLPekNvFX
	 Vgq39l16yXiGATndAKH3GI2fFJtj+gPW9zYq3IHGly0vmI+xh4Xpl6buomiZ1mu71Bx6E
	 UzJ73imihpgHPVeZbZjLjBZkFJAKZQ5EL7GBAn77aG3E6YYmUcSgyAlba3CxIB5mf85UE
	 6fam8YJCp4aNZszw0ldOCRNK3w732SC8aL2GTRmXdVLvxqs73/pusEN+fz/wciRgL9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946646;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:X-Relaying-Domain:X-CFilter-Loop:Received:DKIM-Signature:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=3pqxCVh/lC5fyvOGsZMs5c0ofp63VxYtVRlCtjsQXPs=;
	b=zpwUMpqCIYLbCf+J7nkKAQLs1ISTOavUZQFreq8lUZxxcSprfdTZF1v7NEN/qSVq9qga
	 dtvN84ka48Qy0zsz6EO+++7obKjGg8FuyFDvSbk9DLD9mzf1adYgWk0oIkWphi9MEPytx
	 4lINjWVbZa/QbngaSjEz48sxUSrcKPH4leWA0DpVwLkmo/zOikIrvyXvkIJUT0TXNpEnb
	 uvkIGOhQm/yGP00kjuKyxJWDpC8OgtMZqC/nk7radIT9L4HEo9LqiZvJ0z2IQjvj1Ypu7
	 aJ+hRPd8QJPwLAPcNzM0+VL00nm4Z3F8u2pmXMXPOFj+SbiJdzAoj0eF7XFp/znGC1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KEW8NymI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF45A606A31A
	for <soc@lists.linux.dev>; Thu, 10 Dec 2026 23:50:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KEW8NymI
Received: by smtp.kernel.org (Postfix)
	id 8DE461F00A06; Thu, 10 Dec 2026 23:50:45 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.210.226
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796946645;
	b=YwS8a0RcAu4A7y+gq/ufsc+ZCRgracoZJqGLCGF4vNIGj24v22k/XEXDaKB5Rz1cNwyO
	 BSqEb2p9K11Rg8bfFzs8zXk7H1mrIFWrsppWrnGasHajxxQX1JV5oHe+mcbg9eC/A4l7v
	 Cdx+CQuk7bsnff9WpxoTqE9MEQcaOm5ysG7IRIG1xSCurCDf/AVuoNS7BEf2wITGtpMPL
	 R8HsT/0aQ9wd2bsT2stfvQDSzEnw13cTjJgxCRQyXTsViXmmo/DB1NVbN1e6dFAeh/K5g
	 K2Ft6tWOE5DON6kx4nqEpqr8lMsjBp6eJtN6W3JvK4/X9gdd0cot3u7NDracoiseOYg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796946645;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=3pqxCVh/lC5fyvOGsZMs5c0ofp63VxYtVRlCtjsQXPs=;
	b=BZDbCFOG5ZdQLtfMa8eQbzFRrZJSN0vmTgCl6Ht/8DQ+hmTgRqJwBsgCb3jhWZ/MHOhq
	 b4ZWCTjtc8zLxF2z8MXCXRRK1caU8OThzknMfb37oKPhsp4sBOatn34pvofYmZOySnyAI
	 nk8eDzpe+/2Z0yHkwtXHOJkjtVGWWoo2SNYXtlJLU+LgttElASPTkF9AIiGTM4wR4WKiA
	 QNfObENUzby+NJatJUP1kf5tHSIfgoMyNUIJAx86OqF3A84cgPbgZmuYZCM7oyh0cp2Qe
	 BFAzHN2htpFBS8ADRBzcDnqnMGBkCnMR1IPjnROFuzCkkOv6zGkeBl60n/BEQTQi7KA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KEW8NymI;
	dmarc=fail header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	arc=none smtp.remote-ip=209.85.210.226
Received: from mail-pf1-f226.google.com (mail-pf1-f226.google.com [209.85.210.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BA4B51F0092B
	for <soc@kernel.org>; Thu, 10 Dec 2026 23:50:43 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KEW8NymI
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org BA4B51F0092B
Authentication-Results: smtp.kernel.org; dmarc=fail (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Received: by mail-pf1-f226.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso168682b3a.2
        for <soc@kernel.org>; Thu, 10 Dec 2026 15:50:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946643; x=1797551443;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3pqxCVh/lC5fyvOGsZMs5c0ofp63VxYtVRlCtjsQXPs=;
        b=w7PQ3usVc1xKdKXUGA9iK5uYS0bjy8T3ecB8z9bOLv6gKeZAgpC0zXUjPEddzulB2A
         gngewyR0x37NY1tgAieL3q2pN5wU0//Istciiqat8L5Mp34R0+/7sxkpxNTr033P0xSr
         pFG0pHDgEdVyorPwtwoPf+qnEN1maTx5UzOjw691hCH68lQlfE7cdFXH+niSMFAihZq0
         IgggFmWLkWjYkXspccfvy8Ay1lZK1WGmOJZU3Njk2NdfPoEppM35jG/EnI1D7IhIg9nu
         AqmqhLQHgvhtu80uL+AkDDtZjUsaAIlIvXxcVsdwYQMHv5ZDvGtAHRP6H6v42pIwVUbk
         2vNw==
X-Gm-Message-State: AB4q+uGc803IeLsz08aF5YGGon/Ggbx2PDcNgTGt+qpHiQe9m65hpIEB
	Vt1/BcNH4R7VWtwMROIt4uR48goBD0EkqvGuBQyMRb9tKRf2n6u+hfCqD4oGzXri4s7Etfzu+JN
	x4nY5hH9YWbv7mYJB524sDOrbpbEk78fzA3joAmAL7tPJ4gxAGXKCATWZ0tlKGF+m5XxDBZUCeI
	XLlEmw08rSEMaVhLrgppUMDk9mhax05UqvWHp+70inqzXmEJtxRxsVVlXJ5xb0hCrATsLfYROBj
	o+IGw==
X-Gm-Gg: AZFdTZeT6bXJ8yYOaDTuQQTJUIzMoUxFikCOrz7nld50ID1RQ9XrnGG4g4LAemT4Jbx
	UHAzTBQDRErQ7GJveC3DvHwgw34xurafA/Fq8D6XHIlP18r2B1TsLP6yWvRGwkARGfHxyOfHYeo
	MEseb+Hs3NoTa1YGawT2KzwL1e2OFMGh0ZgPBUFP9Cp8go3U82FbMYRcTPACElR/UWs+wZY9k/4
	/bm9SwP6JmpbWbd/VEP+dlRddf6RP1NGlTOL+JASkUF2Yp5Cpckd4FcesZXNg8DfEPOmN1uYvHF
	u0Yv0weZ7/YqAQ8OrqGQ9k7P+m9TZT1n/S2PoeDnnys/L48cW/pW8ngMVQVadyePlmTYJFLJeVP
	5FEf01GuOhZge1vo2A4Lh6U4YnW5URzJD8JeEsABiSxyM08ffDoWD+wY5C4022L6n
X-Received: by 2002:a17:90b:4b8d:b0:3b3:bf8f:9cce with SMTP id 98e67ed59e1d1-3b8ba7e989cmr626442a91.35.1796946642939;
        Thu, 10 Dec 2026 15:50:42 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8bf2c7106sm119553a91.2.2026.12.10.15.50.42
        for <soc@kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 15:50:42 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-544019b1831so5266651cf.0
        for <soc@kernel.org>; Thu, 10 Dec 2026 15:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796946641; x=1797551441; darn=kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3pqxCVh/lC5fyvOGsZMs5c0ofp63VxYtVRlCtjsQXPs=;
        b=KEW8NymI4qQ0c8+N7n6KUdIHHBiCKaVTTPp3RCvzW3pyj8ssOqy61RY9ljSI6QyYEH
         5lrWP+J0Xj03lMxuukf6Zy78Nlk3jt1aqz/ILzruKX7vxZfnnl9ipFqhUd/D0Pr+zz95
         x5UcZMwMaExkJzuYzcXQXZK/V6o71nhywFQGk=
X-Received: by 2002:a05:622a:454:b0:55c:a5d2:c1d5 with SMTP id d75a77b69052e-55e991b48e5mr21113171cf.12.1796946641321;
        Thu, 10 Dec 2026 15:50:41 -0800 (PST)
X-Received: by 2002:a05:622a:454:b0:55c:a5d2:c1d5 with SMTP id d75a77b69052e-55e991b48e5mr21112651cf.12.1796946640708;
        Thu, 10 Dec 2026 15:50:40 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a761f12sm4799201cf.12.2026.12.10.15.50.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:50:39 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: soc@kernel.org
Cc: Sander Speetjens <sander.speetjens@gmail.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Guenter Roeck <linux@roeck-us.net>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Alex Guo <alexguo1023@gmail.com>,
	Safocl Stollmannovic <safocl88@gmail.com>,
	Peter Robinson <pbrobinson@gmail.com>,
	Tomasz Unger <tomasz.unger@yahoo.pl>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Jai Luthra <jai.luthra@ideasonboard.com>,
	Umang Jain <umang.jain@ideasonboard.com>,
	Paul Elder <paul.elder@ideasonboard.com>,
	Kieran Bingham <kieran.bingham@ideasonboard.com>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Dom Cobley <popcornmix@gmail.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Alexander Winkowski <dereference23@outlook.com>,
	Juerg Haefliger <juerg.haefliger@canonical.com>,
	Manuel Ebner <manuelebnerli@mailbox.org>,
	linux-arm-kernel@lists.infradead.org,
	arnd@arndb.de,
	khilman@kernel.org,
	bcm-kernel-feedback-list@broadcom.com
Subject: [GIT PULL 4/5] Broadcom drivers changes for 7.5
Date: Thu, 10 Dec 2026 15:50:19 -0800
Message-ID: <20261210235020.1277655-4-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210235020.1277655-1-florian.fainelli@broadcom.com>
References: <20261210235020.1277655-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://github.com/Broadcom/stblinux.git tags/arm-soc/for-7.5/drivers

for you to fetch changes up to a2227d693bb80e4aed6e5f9293e4a8722db7ca8f:

  hwmon: add Raspberry Pi PMIC driver (2026-12-07 10:15:13 -0800)

----------------------------------------------------------------
This pull request contains Broadcom SoC drivers changes for 7.5, please
pull the following:

- Sander adds the Raspberry Pi PMIC hwmon driver along with the firmware
  ADC property tag and its registration on Pi 5, and cleans up the
  Raspberry Pi firmware driver (child device tracking, barrier
  documentation, style fixes)

- Gregor adds reboot mode support to the Raspberry Pi firmware driver
  along with the binding update

- Jai and Dave update the VideoCore vchiq/vchiq-mmal drivers: adding
  driver data helpers, Bayer and gray formats, ISP parameters and stats,
  moving headers to include/linux, VideoCore shared memory (vc-sm-cma)
  support and zero copy, and sending data to MMAL ports

- Peter adds the BCM2712 revD compatible check to the Raspberry Pi
  firmware driver

- Alex adds checks of the required IRQ lookup results in the BRCMSTB
  GISB driver

- Safocl removes duplicate extern declarations in the BRCMSTB SoC driver

- Tomasz fixes a vchiq kernel-doc Return section

----------------------------------------------------------------
Alex Guo (1):
      bus: brcmstb_gisb: Check required IRQ lookup results

Dave Stevenson (5):
      platform/raspberrypi: vchiq-mmal: Reset buffers_with_vpu on port_enable
      platform/raspberrypi: Add VideoCore shared memory support
      platform/raspberrypi: vchiq-mmal: Use vc-sm-cma to support zero copy
      platform/raspberrypi: vchiq-mmal: Support sending data to MMAL ports
      platform/raspberrypi: vchiq: Register vc-sm-cma as a platform driver

Gregor Herburger (3):
      firmware: raspberrypi: reorder rpi_firmware_property_tag enum
      dt-bindings: raspberrypi,bcm2835-firmware: Include 'reboot-mode.yaml'
      firmware: raspberrypi: Add reboot mode support

Jai Luthra (6):
      platform/raspberrypi: vchiq: Store audio device in driver management struct
      platform/raspberrypi: vchiq-mmal: Include missing headers
      platform/raspberrypi: vchiq-mmal: Move headers to include/linux
      platform/raspberrypi: vchiq-mmal: Support ISP parameters and stats
      platform/raspberrypi: vchiq-mmal: Support bayer and gray formats
      platform/raspberrypi: vchiq: Add helpers for vchiq driver data

Peter Robinson (1):
      firmware: raspberrypi: Add bcm2712 revD compatible check

Safocl Stollmannovic (1):
      soc: bcm: brcmstb: fix duplicate extern declarations

Sander Speetjens (8):
      firmware: raspberrypi: Add blank line after declaration in response_callback
      firmware: raspberrypi: Fix indentation of return statement
      firmware: raspberrypi: Add blank line after declaration in probe error path
      firmware: raspberrypi: Document memory barriers in property list path
      firmware: raspberrypi: Store child devices in struct rpi_firmware
      soc: bcm2835: raspberrypi-firmware: Add PMIC ADC property tag
      firmware: raspberrypi: Register PMIC hwmon driver on Pi 5
      hwmon: add Raspberry Pi PMIC driver

Tomasz Unger (1):
      platform/raspberrypi: vchiq: Fix kernel-doc Return section

 .../arm/bcm/raspberrypi,bcm2835-firmware.yaml      |   9 +
 Documentation/hwmon/index.rst                      |   1 +
 Documentation/hwmon/raspberrypi-pmic-hwmon.rst     |  49 ++
 MAINTAINERS                                        |   8 +
 drivers/bus/brcmstb_gisb.c                         |   6 +
 drivers/firmware/Kconfig                           |   2 +
 drivers/firmware/raspberrypi.c                     | 118 ++-
 drivers/hwmon/Kconfig                              |  11 +
 drivers/hwmon/Makefile                             |   1 +
 drivers/hwmon/raspberrypi-pmic-hwmon.c             | 298 ++++++++
 drivers/platform/raspberrypi/Kconfig               |   2 +
 drivers/platform/raspberrypi/Makefile              |   1 +
 drivers/platform/raspberrypi/vc-sm-cma/Kconfig     |   9 +
 drivers/platform/raspberrypi/vc-sm-cma/Makefile    |   5 +
 drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c     | 813 +++++++++++++++++++++
 drivers/platform/raspberrypi/vc-sm-cma/vc_sm.h     |  64 ++
 .../raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c         | 513 +++++++++++++
 .../raspberrypi/vc-sm-cma/vc_sm_cma_vchi.h         |  64 ++
 .../platform/raspberrypi/vc-sm-cma/vc_sm_defs.h    | 304 ++++++++
 .../raspberrypi/vchiq-interface/vchiq_arm.c        |  13 +-
 .../raspberrypi/vchiq-interface/vchiq_dev.c        |   2 +-
 drivers/platform/raspberrypi/vchiq-mmal/Kconfig    |   3 +-
 .../platform/raspberrypi/vchiq-mmal/mmal-vchiq.c   |  92 ++-
 drivers/soc/bcm/brcmstb/pm/pm.h                    |   6 +-
 .../linux/raspberrypi}/mmal-common.h               |   8 +
 .../linux/raspberrypi}/mmal-encodings.h            |  67 ++
 .../linux/raspberrypi}/mmal-msg-common.h           |   0
 .../linux/raspberrypi}/mmal-msg-format.h           |   0
 .../linux/raspberrypi}/mmal-msg-port.h             |   0
 .../linux/raspberrypi}/mmal-msg.h                  |   0
 .../linux/raspberrypi}/mmal-parameters.h           |  86 +++
 .../linux/raspberrypi}/mmal-vchiq.h                |   1 +
 include/linux/raspberrypi/vc_sm_cma_ioctl.h        | 105 +++
 include/linux/raspberrypi/vc_sm_knl.h              |  76 ++
 include/linux/raspberrypi/vchiq_arm.h              |   9 +
 include/linux/raspberrypi/vchiq_bus.h              |  10 +
 include/soc/bcm2835/raspberrypi-firmware.h         |  23 +-
 37 files changed, 2720 insertions(+), 59 deletions(-)
 create mode 100644 Documentation/hwmon/raspberrypi-pmic-hwmon.rst
 create mode 100644 drivers/hwmon/raspberrypi-pmic-hwmon.c
 create mode 100644 drivers/platform/raspberrypi/vc-sm-cma/Kconfig
 create mode 100644 drivers/platform/raspberrypi/vc-sm-cma/Makefile
 create mode 100644 drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c
 create mode 100644 drivers/platform/raspberrypi/vc-sm-cma/vc_sm.h
 create mode 100644 drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c
 create mode 100644 drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.h
 create mode 100644 drivers/platform/raspberrypi/vc-sm-cma/vc_sm_defs.h
 rename {drivers/platform/raspberrypi/vchiq-mmal => include/linux/raspberrypi}/mmal-common.h (85%)
 rename {drivers/platform/raspberrypi/vchiq-mmal => include/linux/raspberrypi}/mmal-encodings.h (64%)
 rename {drivers/platform/raspberrypi/vchiq-mmal => include/linux/raspberrypi}/mmal-msg-common.h (100%)
 rename {drivers/platform/raspberrypi/vchiq-mmal => include/linux/raspberrypi}/mmal-msg-format.h (100%)
 rename {drivers/platform/raspberrypi/vchiq-mmal => include/linux/raspberrypi}/mmal-msg-port.h (100%)
 rename {drivers/platform/raspberrypi/vchiq-mmal => include/linux/raspberrypi}/mmal-msg.h (100%)
 rename {drivers/platform/raspberrypi/vchiq-mmal => include/linux/raspberrypi}/mmal-parameters.h (88%)
 rename {drivers/platform/raspberrypi/vchiq-mmal => include/linux/raspberrypi}/mmal-vchiq.h (99%)
 create mode 100644 include/linux/raspberrypi/vc_sm_cma_ioctl.h
 create mode 100644 include/linux/raspberrypi/vc_sm_knl.h
