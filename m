Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695708;
	b=wxXdzom57lzGrLlvzLqPkbnyWOyrbLEV90eFoZkyxpeHxYLhaDKqJwGNHMJN1J4/RCfY
	 tH+SqFRtJ6es3EqlCZAdEishFqKozMrzTQ3uFglPHpQM/qCkR/uJ/f6z+iv2Tn4rLc85H
	 dX8mBXfNh5/YZgYoWm6RZ99PoC3qs0Q31Ym2v1MUHzforDtXteYIkgpb7BNgqzttqwKyn
	 dpSXOynRbTsT3k6k8AP4wrgKB5vzYjfRi9+3wQBtVaQP/5cc0qDAYeeaOAeSTCUx3ERqE
	 rly93HP2lDqNRlFQDh3lQuoo36vBhqHuuqcLxl0P370moT8eDasIdMwjqd8sAgXHexw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MHRUmL/CAVeJERkO4iY0bl6IsPDN3hy04zgIH9NkaPg=;
	b=Mss7tvRsAhHIPdJYnI6k7rv3XlFIxyzfKP0fVhHvwTgyaW3q5r0NmAij/YkuQUkt8FRd
	 HwTZH/IKRZ0gIzlK81mCyatw8R5H/08bKjLETk1cN8cI5Mbk6HE+YKdMOQoR5vA8CLfFr
	 xB4OWYlCJbb23Zm2J2HX3zmi9f87tVsagdHijUx4TqGgMtp6MFaBxJIn670zlyTYY/2Qi
	 wC8CZiiLr4gijA4oJWHB5GjQeq1OoOxQBgGa/+YrOis8nv//+jp1b95A3f3QDFqKljUvq
	 2ASiVyf/FWdqr/44BNSUgTLLtWPovGliwNdRupqdvxSmv40tHGxRag7AHAzYUl6J5Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oTYEuMk8;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED19606A68B
	for <soc@lists.linux.dev>; Sat, 19 Dec 2026 15:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BED19606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oTYEuMk8
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so1766649a91.3
        for <soc@lists.linux.dev>; Sat, 19 Dec 2026 07:55:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695707; x=1798300507; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MHRUmL/CAVeJERkO4iY0bl6IsPDN3hy04zgIH9NkaPg=;
        b=oTYEuMk83rR1JIxKXq1+Ac7DcvGMa7y5bdQXUzw3u8xfkj0Tl1jh/2KcJBAZ1ukgXj
         gZLID8FhcNBaRT6j7W+kKEHQBCO0KrWi3tKQweEoW40eiptMLCoIpYEJ1nM0Zn1UP5oA
         9+ZASTHSecRhfH3+QK7JQ4fIVD8vr0XpDQTDyJvMAgha04fkMAg1qbq9fji6hhFJBTwz
         TszhYmzUZkI4W+3Xhy0XuRqJT/CFFWnDOP2NpiMEHVmGDdgVlnPXZZb5Uo8iJK+XiEQH
         q4x8UdYqSQkmCUuTqWZF/b3aifWZOVsB6VHTHBJkuShL6mfFZH3BIhbW/dpvBQWVdNpw
         c36g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695707; x=1798300507;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MHRUmL/CAVeJERkO4iY0bl6IsPDN3hy04zgIH9NkaPg=;
        b=QGut24sbTYGU08a9O87GgcSxYifVeJ+IOLaSKDxAR4V9lBnliuUudqG6pq2qbh7oOC
         4s6DG9dNnvs+y+/Kp53eq2VK/l7orIWH6ml3xAPrQf3bLQY3fjnc+IC+HJeFxnWnxnC+
         3QIk1V6xVB4dBswfc5CPgFZHJaonL1DbmnKlz85dPZzSbTIK41bJsNbrQFjNy2QbqCC9
         n2aLDymiloV7/+Gb63IkXunesOg6G7hrDQXg3cm8tZzLWdnSI96CoVydpd1bKc4xOgxq
         nma7QpPGu9YKOcU9Pl90y3lAwfp7uMlzsDmepGBoV7SvkoOcO0vGXRYQ3Utj5cP4WSWo
         vmrg==
X-Forwarded-Encrypted: i=1; AL+hErEBoYAjtdIJmDUoGBu/uNaukCnkbVZ983BcwbB27ppx7Xram5I7hlG1SPuCWviGNu9Toyc=@lists.linux.dev
X-Gm-Message-State: AB4q+uHE85+w/Au4li0Dz4cbwtj8wdZsJBS8a3T8N9k7QPTpdcibQGAY
	6cFuG1PJP19Vzu+aQd54ICuQJomPDtJ6jdTUg3+bQtviNKK+EmcPqZ+J
X-Gm-Gg: AZFdTZeX/EaYsWq7JqdsUwjnoukSk7TmKIdiOVCqA4aMf5Ej7XR9EELhjlaaG9+l10n
	mE3JSvM+sKPl8zqmYtJ+5HlacZw14RWdd/fxff4EeLdFiQ8ycSsLug8k5lEAopu8GDP48angWFR
	GHaH7CbOdhy6bCyY3suoSiMHOcBuUCtgByD9BuUgc0lmhXOR9PrvZ/qXvui/Fwnj0k47bYhz/Fi
	kvGm1W8AgoVs2IEJ0yLnKTR2BnJNvB+A16MA0Vb7FGRMFzGpoelFg9YtoCGPGnPsjXwcYVjqmNk
	WhP5Awaqw35l2Rq3VMVJA+Hrz9kdZIgAAGtzK6cNZmlxjMmaJvlIx0IQzA2fukicGpvxgc/VH2h
	ufiDvF+NslsSrrew0H5+5cpl+iMp9gX2zI9kfF3v41iWqTn28N4P23WEWYvb3kxQq+B7Cnj9soo
	nng8UgLqXq2jCpU+7JH9kv7HhQFa76IaiKDMR7TVTuDHhO0h/QRV7Ofy/ffvOMYe5YTZULkqe31
	j0o0r8rc7dqagwEESzToOPM6sWAlWXjk/5Q9alt7LAJDdHJVsPVlsPzEtBP+fTxIVKhBLM/mOuF
	ZmdYqUBlRxODPj2KLCQTG20KCK5Imav+811QmjWBfXYogo17sWd7oBdSI0A=
X-Received: by 2002:a17:90b:4fc6:b0:3b9:c279:8b64 with SMTP id 98e67ed59e1d1-3b9c2798d6emr1095463a91.50.1797695707142;
        Sat, 19 Dec 2026 07:55:07 -0800 (PST)
Received: from m3pro ([36.110.14.146])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm5243464a91.3.2026.12.19.07.54.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 07:55:06 -0800 (PST)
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
Subject: [PATCH v5 6/7] arm64: defconfig: enable ARCH_PHYTIUM
Date: Sat, 19 Dec 2026 23:54:04 +0800
Message-ID: <20261219155405.37268-7-idleassetsd@gmail.com>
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

Enable CONFIG_ARCH_PHYTIUM in arm64 defconfig so Phytium PE2204 Device
Trees are built by default.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 7b4985b29b21..704713ad9645 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -67,6 +67,7 @@ CONFIG_ARCH_MXC=y
 CONFIG_ARCH_S32=y
 CONFIG_ARCH_MA35=y
 CONFIG_ARCH_NPCM=y
+CONFIG_ARCH_PHYTIUM=y
 CONFIG_ARCH_QCOM=y
 CONFIG_ARCH_REALTEK=y
 CONFIG_ARCH_RENESAS=y
-- 
2.54.0 (Apple Git-157)

