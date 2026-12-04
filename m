Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399988;
	b=DAOv5KPlLhXN17iunZPgUhLGgDp3M0qSk7knmnisv8FaFUGwG5LIczSQFQCW6Nmm2Rky
	 d7y5MOH2t+SaLCoMpWQcnehW5KgxEPGjUcTVNsw2K9HvKC5PdipDzi2DSFMm6GtwGf+2J
	 vq1nY0lr2AEUbMNGbBXCevvleywB38AZsQsdgLluoQVMYkR6/hzas2GWID4Pcp5h2Qpg7
	 zb8qR+oRJtY5sKhFmwhnVmwf7aQJPMSjz6HN3MU38USDukbSXMEMUGo7oprm7Aq9XryE4
	 i0Cly6ECqUg9HMIsYLAS7sZwO7tl5oMjwCQ20WHsouxG52unUi7NrEEi55zb7MgMbkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=s8uySvOujxHRqbMuS/XE26/YEZ0rIphncB8y2333cv4=;
	b=wtHnNJ/71M/7EzysK7tXyxDbAyBuShO/N75/RdDI7BD4R8qweuM8AFDCRrMfzdvNJ6v2
	 XYPC8LVnUe5sDrb4er54VXARl9RTUdNKJSlEJMBoMcWFscSUvlCs/ANhfi9wxyoj9e0oK
	 2UiMxV/C3LwK7u0MS8Ax20KNbTRDtIRx0ik6uQvWuihsmxydyGcCQPeLPU2c5lsqtJY9d
	 OEiOVcAx4jQsCMUzkEJ8r/oody2LefjMjd9T/mzAinmzxxeKFDJSGtsdTvFdBt7jRc2GJ
	 Z4EkLFdAHBWmov7zAweVMtIK20lWM373WRaHv1hEj+potqVzL8TKwsPkVOEYkmZnBEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vW0aCAWP;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D2E606A322
	for <soc@lists.linux.dev>; Fri,  4 Dec 2026 15:59:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2D2E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vW0aCAWP
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f03920c477so10523925ad.2
        for <soc@lists.linux.dev>; Fri, 04 Dec 2026 07:59:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796399987; x=1797004787; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s8uySvOujxHRqbMuS/XE26/YEZ0rIphncB8y2333cv4=;
        b=vW0aCAWPQvHGc5rUZfFNekLFAyzFIBbUJkR6AyJyeigRHz3UePLfAA/MVSD1cegVR2
         jMRPUQQPaNa/H8HGrHsMrkXzlvrwUxAS0ydxtaNBz0L4+n8uRb/NJPlEcbyhlpBEZcGK
         VLhKMAJsFx80wFTAnETGZ+RNg9SCZTn/99NR6MvxCM2t8TVjFV5U1P0OnKuN3/Tb2zht
         fUKP/+EQmt/D56O9mGdZKpw9d5/J1+jenQvkZ7wJhJgF/KS5cF2y9JruZRe6MA/vqoFg
         zjuCLrnJfzaFNshGOA8AX+mO9KqniNEYlJzr0MY4bvuzUy43aLWb6ef2aIOwtUhyCXfU
         tFwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399987; x=1797004787;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s8uySvOujxHRqbMuS/XE26/YEZ0rIphncB8y2333cv4=;
        b=Y8CujxHqVb56sTu71QpJHxz3RphA6zdkEbphVEbqRmnmRa5tfQTaxygL4VHb/ZSLiu
         faNFm1BnUFQuRpWfKGIxXF+JOXVQ1uzOycXxpIJWioK6R2lUS6GEki7Ma3ckJgRVoqeh
         8sULviSuq9LbgZJXDjWGnltJdeSlAc7F0USdkrzxVSUXlMHc/biAfFXRC8hZeUq/3RZb
         0yVKOX0FySzxyCbBP5EXm0zfVV8cItwLHLINLL/F567eb0x+cBnHCv1NtJVBaZggSIxu
         1hiGDIjSFBrzMbz0N2CJEBv/dBWsDpxfVkIi8GU//pF0GIloKSvh67AM08nr7mLo/Io9
         QGJg==
X-Forwarded-Encrypted: i=1; AL+hErEw9pp1oBBWGbhZpEvS966RwezCXslvXvzq/RjxwA0hew0/xu/1nxeSyWUPndELpp7WNQU=@lists.linux.dev
X-Gm-Message-State: AB4q+uGlMtvWbMhy9fjCcGcZuPkPvUT+eyLaJYmD8AhrmGV5j1LX5oVi
	nBMdiJP2JvZKnJV74heb3vR+wgvagy57MWi2/gD8P1CBGvX6toJchwuF
X-Gm-Gg: AZFdTZc/L5JSrmwH4jy1P6i+mhFzKYAA5x+OFANgvbMbmZ6WcBXcs6Jxm0Lw5VO9dRG
	58sy0LF6KImm9v3kbDgBc8X1EWeXxp10w4Omrst++HmKAwFGbt/P/pBzHOsWg99a+v74kafMaPf
	TXdzcsk/TXqUBt5MDDd2VJhdfHcMRbix1MIQLkf/z35UHbXs9s24Z+jUTyJRD65774L9afewP6G
	YR4Pra92XSxZFAlb9PAa6ozcs77H2y15ZuxOaVgNRkl0RkDtOdowhOeEC0dnqZQs/Lm7e3hIMKc
	+wAUThch3FHPfk7ahZcG2VuzKt41OGyqkf4FPlyfMYmJNjmi0G9yiA21LDWNx9gmK+S8UBVB/tM
	6NGZpMODD2rY2ygl/VJLYi10+XphP6J6bx4lBtSlRwAZeCdXanlvVb4ISAtmJ6QI1iD1CO5vEUN
	cfbaggkve8KB5Sc/bkvGi/lUzN28aHntSEJvjvqm71HOjtLyfRrv7q+QTmx91vFW/6yb9nYp0PS
	17VeE4m7PET5IAm31Q072G2GKUNs/xR7y6JF6endOXid7TTHXOzyASf9JEyw6JFsrHVvVFdHZiS
	yVANtm+nV0S1BLYo3SVdL+o=
X-Received: by 2002:a17:903:1104:b0:2e6:1c21:158d with SMTP id d9443c01a7336-2f1ba224d2dmr26660375ad.50.1796399986878;
        Fri, 04 Dec 2026 07:59:46 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm15021975ad.48.2026.12.04.07.59.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 07:59:46 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/9] arm64: phytium: add minimal PE2204 SoC and Phytium Pi V2.1 support
Date: Fri,  4 Dec 2026 23:59:38 +0800
Message-ID: <20261204155938.29156-1-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <0791f7d3-67d7-4146-8f05-b70a7ece1a7f@app.fastmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com> <0791f7d3-67d7-4146-8f05-b70a7ece1a7f@app.fastmail.com>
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

Hi Arnd,

Thank you for reviewing the series and for raising these concerns
directly. I completely understand why you want to verify who is behind a
new SoC submission before accepting it.

On Fri, 04 Dec 2026 14:09:29 +0100, Arnd Bergmann wrote:
> Can you tell us a bit about yourself, what your interest in this
> platform is and what you plan to do for the remaining device drivers?

I am an independent developer working on hardware tools, embedded Linux,
and application software. My GitHub account is:
https://github.com/LHX369963

My email address was previously kept private on GitHub (and some older
repositories were committed under a different address), which is why my
name and email did not show up in web searches. My public repositories
include STM32 firmware and PCB design (custom-psu-firmware), Linux
USBTMC lab instrument CLIs (such as sds824-cli), PCB review tooling, and
application software (BIT101-dev/BIT101-iOS).

I am expanding into upstream Linux kernel development. I started working
with the Phytium Pi V2.1 (PE2204) for a performance-oriented embedded
development competition, forward-ported the vendor BSP to mainline Linux
(v7.4-rc5), and test directly on my own V2.1 board with serial console
and cold power-cycle boots. I also recently had my first upstream kernel
fix applied to broonie/sound.git for-7.5 (commit e09a197917f5, "ASoC:
es8316: fix MCLK_DIV clearing and 20dB mic boost routing").

I intend to keep maintaining this platform long-term and submit the
remaining device support incrementally by subsystem:
1. Minimal bootable SoC and board support (this v3 series)
2. Core platform infrastructure (pinctrl, GPIO, reset, I2C/MIO)
3. Storage and connectivity (MMC/SDIO, Ethernet/MACB, USB)
4. Audio, display, and multimedia drivers once cleaned up to upstream
   standards

> Do you have a git tree with a complete port that you maintain
> somewhere?

Yes. I maintain my current full v7.4-rc5 out-of-tree BSP patch queue
(86 ordered patches with build/check tooling) here:
https://github.com/LHX369963/phytiumpi-kernel-bsp

It is a working development queue verified on my Phytium Pi V2.1 board,
from which I am cleaning up and extracting drivers piece by piece for
upstream submission.

> Are any distros using that kernel?

No. I run a standard Debian arm64 userspace on top of it on my
Phytium Pi V2.1 board for testing, while Phytium provides older
LTS-based Debian/Ubuntu vendor images.

> Are you coordinating this with the maintainers of the
> https://gitee.com/phytium_embedded/phytium-linux-kernel tree?

Not yet. This has been an independent community effort based on their
public GPL-2.0 tree (linux-6.6 branch). I would be glad to reach out to
the Phytium kernel maintainers and CC them on future series if that
helps coordinate upstreaming.

Best regards,
Harry Bit
