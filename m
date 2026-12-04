Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346025;
	b=sMJOGwpYbJPIGV40ru4CljJ9AiFUKcA+nOB2cfO0lt2s1cLmkFBWfOQJcPbRNZPViCwJ
	 sD7rUyuCuD1748B1Ja8MT0cwetboQDMzaLrp6Nbh1i9ZC3bZSiRI0DZtCNJWfFOPCkriD
	 0rE/ZX/cPjz2z1ILD908K9A69M85S03lrQRxHdxv5IRa4SlIyqcay8SUgyS0A7Uz/Str5
	 9k1LbQh6Ey8jcOJryV1C/1ZvGuQIcWQNezjeOPwGwRqDklliK9dZ+enndOcjY+loDKSYZ
	 7nwP4QgXBNCjPkeKijnd93cByNIHoG/kw31gz4Ip+GKmlVpll/VABxwRPBXtOZluG/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C69BU9novydddqF4OXE9Xj5An1vLF7AzOKP2cOll+w4=;
	b=RvPcmwEGhSNYhdrbaalrWnVeOrxqhj2ML+ULB1PhWBV6T3i8StXfvmnwsLRKIiDmLL5v
	 DZ3HaLKiXVu9QlGVgSwrPxJCUZi7hO59s0gk6QY1a/h8StKFFSGQWOMv6v/izfc3j/NS+
	 D7QJcAK7AHDFv+4LBOz5NYyoxq6qAIB2U8O50CSNnVdRAwXhkY56Y7YocuG2rOOzop3eX
	 cvMLnPlAoj6u9i9mL1OsT4AnDI7D7iHXIkp2/l+Wmqy4+7i+k1y1IUOg3WwkZWzX1tCaA
	 MdCsYHrTC0NfYZr7nnwGOcBWTXEEH9GU2wpYsamZXP2VRA+oodTXukBSaZjY0Mkpjng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rwy6go6N;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1337606A32D
	for <soc@lists.linux.dev>; Fri,  4 Dec 2026 01:00:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1337606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rwy6go6N
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f05b465cd1so3143835ad.3
        for <soc@lists.linux.dev>; Thu, 03 Dec 2026 17:00:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796346024; x=1796950824; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C69BU9novydddqF4OXE9Xj5An1vLF7AzOKP2cOll+w4=;
        b=rwy6go6NV6uhfnI4HSDptj5yax844v1vsdcHH5E7IEFNJbp8eT3aUTGUdgvvn1aQ6l
         QmTZ9+448dTD1ag4U1VdEbAeNuehJI0r23wkqUgfxnrbzsQjI6BzhaTm6LF4eGZ7/5gw
         RQ9Nr1YhFPk5hZ6WOREyVO8QkOGDs//oytYyr/B6HShiEmHCW/SlPC91ctrzkr5vnycJ
         9FioZ28qxXNH6W6sf981XQsloSbnM/AOZv/f+Prb2VamwQeUvfkh++iCDEY1Rd+ltAoc
         4Rs11bK4qaOZWJknCROcRjuG65zVmM1nz3kgwk2l5w6ecKmJg/vXR+dSGZLBAKtEkPOq
         ohnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346024; x=1796950824;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C69BU9novydddqF4OXE9Xj5An1vLF7AzOKP2cOll+w4=;
        b=NRsmu8PKlQhDhEYJdce9ovxBI0b2E+bcbLZovPz8r99rsUq4jYOG3qppfdGV13aEyK
         p0mWxB4/zATSH1y6uSwWrYm8hA9HVY8aL3MHJKgg9/ZCX72ADdWUSG4WPGFndQeoSwQe
         oD3tlbRuYfFnFp5DLTC/OowUui52Gv/aFeRj0GYRqdxeOe3PtS7RS1BP+G5FHzeF0g3Y
         B0jlkzJMgKURAX4QY1qYp/ulcsyOBr71ggavjPGOmJkm+XVzehXXTQDCtBBeF8tocIFj
         gcbdmEq8YcgDridOjpN+wBlCTtSfhIhgRL0v4wI8kboo3TZ/Wd/NOIAtT/UC9+WEPIW9
         dZZg==
X-Forwarded-Encrypted: i=1; AL+hErHSLaOG+158ECDlElltXpvEDVlZQRcC2Cuo8hadCKLDz2Q2+2l/UYB3l7mIcw+d9CA3gec=@lists.linux.dev
X-Gm-Message-State: APuU4Z81t5+q17K99nvSJIevslwBYsxROGrr01wYh1k/cgcHerEpYYIY
	wcYlDBjcJEJfC/SAMrJmlXiPb0Q2IHpxjpgRF25cWXIE9pvUCBsZad5E
X-Gm-Gg: AZFdTZck1Ej92OVD4SVuIjOdVPTI9V1VvcuyfjUg+4M6oVQKDBKkX7HZSQt9SycumdJ
	XWLJa0xrvXDT2bIPPs/Sbn3afOlPzR3aA81MRWs1ON4qPzC25qi/ZcDaxV45k2wUckMkYw1K47k
	WOCIK/orC7KHMBrEqbQ6O4Y1GOQ6fWzsjn4q9dfwsYLmJX0NcPUcBFwhL3CMFClrIG/Be37AzxF
	R2vSS0DLYL9l0/cf8IfzecSBl/TCYfB2WQRFpGQbf2YupdO+T8jFTsFivkg666vMF5GUFOAzkSX
	fZLBYwzGRiP4lwzqcEg6d5rF9jtTLWrfn1puAdV9+QA0W6cvqOqIB74SsAbZ07BJ53gmufGPp5G
	obVAQD3fT4dGBqZrxz+A9vP9ugQ0h5FWCEjNAs6+Iwb0db47Wq590TqL/Vi8CsybIJ0jnCUv2p6
	tBtRneslUn661BQ7lfZl8BZl2tBYT7Z7CgMJAnRjT3DWLIx5L0LIzVnmKnZCMrykJZvWVD1MzjQ
	RgchpimUTBjD75FOsFyYw2rYxsrpGDHUar1SiQT1XB85Gj77aUlZxf+bLYtdImb/LVq8txtAaKM
	hHRgZGtR4M+pZcdLqnS4Tk3SGsoS/JaN1OdarFZdiQ7bUDFbx8SduUKWESY=
X-Received: by 2002:a17:902:e845:b0:2f0:21d5:7cc0 with SMTP id d9443c01a7336-2f1ba1f0437mr2793715ad.41.1796346024231;
        Thu, 03 Dec 2026 17:00:24 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.17.00.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 17:00:23 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>
Subject: [PATCH v3 9/9] MAINTAINERS: add ARM/PHYTIUM ARCHITECTURE entry
Date: Fri,  4 Dec 2026 08:59:05 +0800
Message-ID: <20261204005905.29740-10-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204005905.29740-1-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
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

Add MAINTAINERS entry for Phytium ARM64 platforms covering the platform
Device Tree binding and Device Tree sources.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 MAINTAINERS | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c..33765e001c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3463,6 +3463,14 @@ S:	Maintained
 W:	http://www.digriz.org.uk/ts78xx/kernel
 F:	arch/arm/mach-orion5x/ts78xx-*
 
+ARM/PHYTIUM ARCHITECTURE
+M:	Harry Bit <idleassetsd@gmail.com>
+L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
+S:	Maintained
+F:	Documentation/devicetree/bindings/arm/phytium.yaml
+F:	arch/arm64/boot/dts/phytium/
+N:	phytium
+
 ARM/QUALCOMM CHROMEBOOK SUPPORT
 R:	cros-qcom-dts-watchers@chromium.org
 F:	arch/arm64/boot/dts/qcom/sc7180*
-- 
2.47.3

