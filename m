Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695954;
	b=hbyf+wVMXAe7+t458OgPFMEzCgXCJ/3Pt0HQad/JGJrVR//bP9dOtypFcNMogmJncBFM
	 jKUz8S7BkZWKTQjNKRXUSwmX8SdzmPqE65/DlvI86HIral4oqrEj9jyCotsbaj3bTRZmi
	 EGTrJJ4+5bWO5RPwjCzbAoZL10G45APv1HfdL4+aBdCsCFAAKIDyhH+QwN5qVrU9Fp9GN
	 JG1A/QITs8zWx3WM9R4AlSJH+ckU5LZVVnNCwKHIoE8VbaX3tTRIT69faRh+KL2OZhyFS
	 n/L1h9H6MTqphC/wqjQBVU+VJzR3zNfNJUB09Q/NWvgEzkFtSoKo285Eubdr7jPCJBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CN/Gxpp7kdpxAoRkmOD5zdX+sapIQ3Hx8BAiLV3Qd9I=;
	b=Pb+7sWhayXYkkE94VSzp8e5p+wjqFbIgaaoonYsdCZdNwvqPwJJr/9VBgDXlP4Usx1ki
	 X/usgfX8FfviEKPBPOO/JAMY0QX2lArv2lzgqe8m77+SRu55Jx2WVQyjofAAEshxqHjjD
	 fgz+WgBKss41rFHHVc0IdZT/AjEPj8qPOC6C5nCkfsD9xDwoA5DU0p5aTeidALVrlW0Bw
	 sG+v9dVmn9e6nqn4E78eUPXTGiEpEKeoY69nfN9ifG+IdfCgfi506Y+wPjAc9VrhzuE/S
	 kZdwrpuZ/0L4bn4cGrbK9/wbcyRSDmTQzlTjusNLTytP/kb3n+mB9U1kxR3hdBwH2nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b2xxel+U;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39CEF606A332
	for <soc@lists.linux.dev>; Sat, 19 Dec 2026 15:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39CEF606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b2xxel+U
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1576445a91.0
        for <soc@lists.linux.dev>; Sat, 19 Dec 2026 07:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695953; x=1798300753; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CN/Gxpp7kdpxAoRkmOD5zdX+sapIQ3Hx8BAiLV3Qd9I=;
        b=b2xxel+UPeFqb4hfeHr2QEuBudPqljSj5bTa5S+x+rikwU7e/8+A3zvIOSbnmJAcFO
         OJkEWGHFP42N3brqSnxz55f2pTobyGDEQmaNBbxRc2YiMWYpEjTJMO9E1A433YeLgXJS
         QS9wT3bavYq3QFaF/sFJEKAhNdVIPXzAEUVKBLSnjR+aHliReal+9WfWzz1FSlyhpsRS
         pGMYGVVecjiagk2ZknFimXBqsSFToZUtgX9z3PrRkKr6RiN04xEuxd6CLd89EHzSkMI9
         7Bfwf9AgkAnuvyed12iAAr+alvGm5PyGUS5RwfmF/X2DH4l/j6MG5/MBGAUbZhoO1+gA
         lZeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695953; x=1798300753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CN/Gxpp7kdpxAoRkmOD5zdX+sapIQ3Hx8BAiLV3Qd9I=;
        b=eef3QUGmJ48oTFXyyufhAHClt1QopjQwa3hq4ceF9AfIaOCGtebUoBJQuxJ4kmxzpT
         jLRlnf4IhFzmIiBTMFmXaPVZ6QS5toEta8rwtR8K4Wf1F8eVZOz7F83DXZ5yIQaz1ZSd
         FUzyMhbwY1RhXpOwv6ycawTSltYH/ne+ZOe2D8h8WTHIK2shp/GR2bnfd/Dpkp71ok3a
         p9IqmKRJYKAsIL+mwGxt1AAZGPva67WLy32ru/11HHLUKvujZ5OnmSJFwm91bwk54NuC
         Kbum4ecVx3Lhwmq5P9N4bCORqr4+PgEam97BkcecEHtUtLz87xaESZxa0kOzp0QN5+wf
         a0iA==
X-Forwarded-Encrypted: i=1; AL+hErGUsrkk+n/KDR7p5pmoOizOAPAj5DoiZyUvAQLH7Qf2GYaB8CnrFONjQ1M/PqOoyxpg5t4=@lists.linux.dev
X-Gm-Message-State: AB4q+uGanMGLv/1TPyaE3COvI5B+5vH3SKSLB6HQLK04RsoCZT0+G70o
	Siu0QkgmoVftdsXPLcM7hrxzPc4rupfrs4WZ/d897j2/MrE9G1Jp2dIi
X-Gm-Gg: AZFdTZezPleqRyzI1M+0QzdfylpNi3py0/3qwUFuHkb4peJi/AZmpLdjfVw0ljLNYj1
	ued2YiDeOvItpfxGo2hgvv7ft7tIQLcAy2rw/BXRAygnG9HauBg56tuQeMuQi4llI0twjFIhIz9
	G0KhbbJTNYvtuDfldA1BA7Dbw8EIVZjlwj2XxfU9qwFjodFDIHNoUQqjkUbXTCB99d4VTwFWGiP
	yAOKxSb/t4un8hjn9yfYXjUH6azsK/jbMzJOvNLgvFhlMjmNW6VzWlwiAkFWtgqi/g8j6I/Bxvy
	oHS+2jjgoR8btcg+QCoGlTWPXBUuZ78EruQ9h00NvcBXRVLTnp3xnD9CYdSPWPIDRiyVbHZSCAa
	t1nzngmu9tki5NZoV4dRRQa+uJvzgwtibhJBVG8pUrErGc+hFnBnffz73RgyeqDy0GsuiBQ6PDJ
	YWfyrnLaLaWeUJa4gqWYE0S1+Drs4s77+0PX6++mY3ALEiULHQ3aEBNhbe6LSXTDOahAbjOnpa2
	wWY4fiFl2ZqWhVoe4Etxw8f+pVrjuprJDeI5uOrj3gesxKLJcN0GSr356C01jzbINs7sktPzeyN
	H3hy6mU2+11svN6s1YNtGQV3754u0L+QOnYyweRkNiKl
X-Received: by 2002:a17:90b:5650:b0:3b9:75e6:b9ef with SMTP id 98e67ed59e1d1-3b9b68fe816mr1747461a91.19.1797695953516;
        Sat, 19 Dec 2026 07:59:13 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b08dd528sm3816566a91.14.2026.12.19.07.59.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 07:59:13 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	soc@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 7/7] MAINTAINERS: add ARM/PHYTIUM ARCHITECTURE entry
Date: Sat, 19 Dec 2026 23:59:04 +0800
Message-ID: <20261219155904.38646-1-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219155405.37268-1-idleassetsd@gmail.com>
References: <20261219155405.37268-1-idleassetsd@gmail.com>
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
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 MAINTAINERS | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 38fdab4554c6..04a94916036e 100644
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
2.54.0 (Apple Git-157)

