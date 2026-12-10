Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916476;
	b=uvuzcZTSokaGPIUDCsmf95X86BTfn6PXlm/m077T27JLdynq8uke82Baz51X1vwfGfIS
	 xDcK4+WPbvA+virS7Aml6/sSX4VhE1a5Q6tZ913NgX3xygQOzAWBtOFKsiLvvGyA87khP
	 eN2JGcRz06JoZ6kAClsGA+Q0cOAHUej8YY2OrU65BvmVwPwok20UzC5bTYtFxOkq+P6wv
	 e0mJ0fgNKME42fl9fGIXx0mlk5XFxKlU0cIW4YeCByVKcgwiCG8NhoItyOuTVTNMnkuqo
	 U6ur1CqfT7/MarMbivCtV+D2CfdelgX6BR0yrAK+UXOVHI5Sc2QW+xwKoHuyO0TDiTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mSuOuQtNRCXKc5UXP6pLjqrhcKKP2wK1x8u006aU1rI=;
	b=S8IXUsQXD6DEkV8ZxUSDPy0uxrQOSh8MTZ5241mOdgsH8mqkBIyaCKlbk0Rllqt+9uvl
	 2UGoXQlNtRy7jAqF82moOyYPG9bApAVOonfRgTMlr1OxAhnyEBV95vtTKFiWOqOK/grJI
	 3oJUOvP2qlf+z/Tf1P3P80YuLXF5eQwHPY2ky5NYNsXyBPAV6qAVfm6ervO0kXefy4MQq
	 YwNjbFm8FRxLYqfUyA5r3Wqf5oDQ2glGA8LoCLxnX4GsC6wEuBtmWLQYfzgJxwxYer4Tb
	 Ltwp5z/BgBUz4DiAjdm6P0lOx0HYh9WJtyDql+10toYctOTa0G3ELewfL4zll8FPkRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hYYwF6Jm;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 789BA606A33A
	for <soc@lists.linux.dev>; Thu, 10 Dec 2026 15:27:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 789BA606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hYYwF6Jm
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f1d18fbb98so17355965ad.3
        for <soc@lists.linux.dev>; Thu, 10 Dec 2026 07:27:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916476; x=1797521276; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mSuOuQtNRCXKc5UXP6pLjqrhcKKP2wK1x8u006aU1rI=;
        b=hYYwF6JmC2b7G20Dp+27Sl57biDdDVzzaO0pYk8isg6mPeIww8gv5TrXNxRQsKUb5d
         M8HXFztfV5oJ7w9okCkOqycBX3vvXaOQ5wJEMMNf8F/Fi/N0YE3XjotTcXB5y5e+S/5E
         hdWBy/8mTwCIiY5Ll+LOCT8r/AK62bb8+PW6bqbPrfwntncHkiJZzhq4/PFfB3zfqsg9
         43W7Q5mkl0la+xhXIEidRWaGJYJpakLVcMoYbxGceAfgPqOCErSwiaL4zqHzqnyufTKd
         KnvAvipcuOsuWEpTghktUOWY1kEVzh6Ch0hfxeIkIDUPT4jG2wHXM5rMzRRauoV8QlfA
         j+iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916476; x=1797521276;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mSuOuQtNRCXKc5UXP6pLjqrhcKKP2wK1x8u006aU1rI=;
        b=ZxEpRjd7zMnuIZeGLQJ9rSUAwDkLMVU6t4tgDlBEp1BO3p2DuJTdxLynQ/cjJUr80m
         0UfseAZs0d+fMrFUTC1CQ6R9W3t/hOWeSxyFhzStSKLdqRA4uc5Ek9fztUh18exjHSYT
         JEtBmo4iKLiHkPjtUfapVt7Rv54h2EO3yHZss0PVNpqtThpUZ3qA+7OlxsYVOqG9GD68
         0nJQ2Sn93WVfG/XpG2yWiBwRWArSStXq/qmG3GzfYwwf8CSvxJ5bnPec7kfSwzcxkRV2
         l60pKiB8/yURQuIp8ajz1opXnmuJy+Bu7PFPdOC2z5gVkOux7RncYUmgHxt1JlJLLSI1
         3WUA==
X-Forwarded-Encrypted: i=1; AL+hErHBUj+yV9bAMRhuw4WnSXYQLjuQ1fOXhcs08hy+bH0Cm36n2802SyL4O8f6sxB392ahg1k=@lists.linux.dev
X-Gm-Message-State: AB4q+uF00MjgEtpLOcuKiP4/alznsSEJqMkwAB5Qm3kwmHPD3btQKowa
	e/+LVoXn1F/7ih0Lfb4tKuN8nFSfn7xr1pox1z+fDn9JflgdPu6DnFsE
X-Gm-Gg: AZFdTZdik0ZcfoNCA36P0sFsxORrKP80NjYx4ZLHl3RZDhdfxtVz5vuroViIOrvJOC9
	bgNFyUGsmps+XaNYz6kukhzPSINjAzJ5vfgq/X1yfoxTgUYrax9Z5Xzg+I/frR8jejxxAeVVOE+
	3zCm0ao8msZhBGAWV3EEQ/cec50beY034PTickk/NA8vMmY2lHN+4/DQyNsMoYWf1hTFAVRn+rz
	J0LjQoXabUNjU32MawT80sG5pTDlwkjt+frdecjfcriXtre6HIBLLW3Tf5gCTbzF0315YQ3VoyC
	n/BYiXsVKwcq2Ze1wTj3BtVVLKX/Zp7YCg1CzGMUeAh+0/+rpT3glHyDWJ3xzksaz1QhygySiAo
	gspUypG0trANMUTSbKLBLhK4DkIR+uSM3L5CxOQJIAdy6sT2xzmQsBmi8AjMie73ibYtvjB462l
	RuLtDCcwQrcQDlL+dzlPtT/Zaiz3q6elWShP8+4nb6sfW7K+rXM7CuzD297E0p0pD/qhuxXORG/
	1rm/WX/uWWYXv3xtltfI1UFjo9FH5ZQ0pQVnJY/ovyF7rudIXviavJ3FGCZktwc+izCcPCznyzj
	VmRwS6j79UhBbpwIr2FPRNk=
X-Received: by 2002:a17:902:e5c4:b0:2ef:d82a:e148 with SMTP id d9443c01a7336-2f42c42aad8mr70175385ad.41.1796916475809;
        Thu, 10 Dec 2026 07:27:55 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.27.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:27:55 -0800 (PST)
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
	Harry Bit <idleassetsd@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 2/9] dt-bindings: arm: cpus: add Phytium FTC310 and FTC664
Date: Thu, 10 Dec 2026 23:27:24 +0800
Message-ID: <20261210152731.95070-3-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210152731.95070-1-idleassetsd@gmail.com>
References: <20261210152731.95070-1-idleassetsd@gmail.com>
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

Document the CPU compatible strings for Phytium FTC310 and FTC664 ARMv8
cores integrated in PE220x SoCs.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/cpus.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/cpus.yaml b/Documentation/devicetree/bindings/arm/cpus.yaml
index 96136b70dacd9..658da1fdc4ff3 100644
--- a/Documentation/devicetree/bindings/arm/cpus.yaml
+++ b/Documentation/devicetree/bindings/arm/cpus.yaml
@@ -206,6 +206,8 @@ properties:
           - nvidia,tegra132-denver
           - nvidia,tegra186-denver
           - nvidia,tegra194-carmel
+          - phytium,ftc310
+          - phytium,ftc664
           - qcom,krait
           - qcom,kryo240
           - qcom,kryo250
-- 
2.47.3

