Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798549436;
	b=eznVTPTrF0AJSkf2rEYQU7B/IYTzE9S9cgoZXUbSZ6LKj5VyuCtkwyrpux7bJNH56b5o
	 W/YETEd4n5zZn6E0lUngWtsgWqNd10ccPkimutbYdRSI+koBqLlIYHQu9kWhrEKUaKNcM
	 Pofuux6TjzuvkvkdVbMNy9yYZPcp17+CS6XY5NenwR9YQGf8ty/ucEYnHfpC4BRhrHEK/
	 xJHk8/qVlaioVNFeLOzNodTFaN8NADbrhVnqZaazebFLUZNP390oO0xODUwz30tgNWVHc
	 8Sl+V+o3n4ywW5N36GFjCqYMD5J0IBIlTZ6DA7ZoIPq7PpHPTOIpT07FpySKUN9woyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549436;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ap7sv7ELWJC5CESmBpdPhGLHRWMooda8O6LARISFzmg=;
	b=VnYcsoRny+5IC4AxkoC3cX428JxDPxgQAJErGr/n9U7n0GXI1QmDte8Wt7zOV8mBXxoH
	 s2EEub3SZ4L5RxYQ0UuGKHeg6x0jrvOlWyrFMRQQfQCniTRwNkfvB7OWBem9sXA44xHwW
	 i9VUBmQQWvP9EvYnaCOn8yBZD318gywgqjAW4znkpaZcL2LMArw3BjGYTupH9lR2W8Kyc
	 GKzyniLWbsPKhgsz95rjsZfuz+aY5PvtlHSdBbStTZixIjprTagn0OWXdZ68bioJHKu9r
	 GOwGeFD8U1mqRX7D8HS61Xlh+AyAwPtRTjio1JvF89hI5ZXVFMpjC0SyWaUxE+qQ3AA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EV4a9B2D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBE70606A31F
	for <soc@lists.linux.dev>; Tue, 29 Dec 2026 13:03:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EV4a9B2D
Received: by smtp.kernel.org (Postfix)
	id BE06D1F000DC; Tue, 29 Dec 2026 13:03:56 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798549436;
	b=Wlu2QGqDZ/6m9S9F9qubFrgCjrTrOVdXOWyxAsZ2paNggtbbZ7EJhVIX3VgEbXjsKghO
	 1CcRbYF/qoNbOHDnPuaQQtjUjqqtbDT6xAry5k8+j7eMc/y4+fktjpVTzpfKLaozB3x70
	 d4k30GkKlcKbeEuXrFZAxlJKyvyu1Rb9OQinv8qPIUUNmUML6JfC2sz2TEU5V/OskmGp3
	 nOJIADOMXKMj0OZmjyK51cedSZY33VNedK4Iglr7MiIcErNzMGDzS5m0cwBbp9Y1Rco6c
	 cqes7voNU61qDFqAB+2Qb25U3xVmfD+dJVikfxAVfLkTmN85UP2Mj91zvloJ8NAMjcA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798549436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ap7sv7ELWJC5CESmBpdPhGLHRWMooda8O6LARISFzmg=;
	b=NWiTXZD99wN2b3RcOZHTBFNLie/FtJpK5bRDDlvmdRcFfuYlsTf7CBreGKJu4ZQxzbky
	 1cywY19rBiqhkQPudslmBL17Edid5uQZVJj+aYYS/kJN7F6DDLNgEP9WQAs4EMj+n7YAh
	 py0sUeUEOxuMH+ELUDW0u2wNO8DCToyxZpmB8xAqezDpz4q2PuR6G6qAFi/ob+VVHl5hH
	 mi4/cnIWnUMFoYDOJWn32D9qxsVe+hszc/NTbnFxvS7pqDdR+7rMKg9lBltZSL9e7H3fq
	 GqPLsVnf+zgHPAIlYc/XMIP5ijnVwgcb6MEVVX5c/EhlBkC4RiGK4cqeHboKmLmzbiw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EV4a9B2D;
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AA78E1F000E7
	for <soc@kernel.org>; Tue, 29 Dec 2026 13:03:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EV4a9B2D
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org AA78E1F000E7
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b9b4c43f12so2793766a91.1
        for <soc@kernel.org>; Tue, 29 Dec 2026 05:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798549435; x=1799154235; darn=kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ap7sv7ELWJC5CESmBpdPhGLHRWMooda8O6LARISFzmg=;
        b=EV4a9B2DardpLse0flAr+g4a+1qqo7k89P53q/abFiqpo+xU6dUUH1qvKvzVAZd0lZ
         pKPOvuN9EJ8rb9kdkrLMZgfbEHMuSflbKciXnhNP14ntRnaiFuUcX9TF/TJZ0OyAhm+m
         Zj8SoOqp1U9yoy5uI6KRIpKRscGaW217JskbrVoLIEL1N5O+cYsWw2PA95la42nAJtcu
         NyyOq9umMCqZOmbcRzlictbnao6YRKBzuAFQDue5/x4XwW0AKHLyOXKPy71PAn+g8ANv
         b9Wle3yNvL12Ru7Upr85VWly15WIJpxNNunCussx+FSFE8lzHXN3YVY7rqwojR3U3mh4
         9iBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798549435; x=1799154235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ap7sv7ELWJC5CESmBpdPhGLHRWMooda8O6LARISFzmg=;
        b=t0Px1IZXfljH0L4PQM3PkFVNSMjOsm9LrRi0u/6+FVzIuMufHg8+OBUqjJ6SR7pfjy
         Yl/AG+OwfPiZc9/2US4i3n/rZScLUCvHouLyLiuIAqeUoFSySHGFqnpTvByEpzfHG6gi
         8z4aA4uZIAdhCLgzXhqkBw4uNj47uFDWlqxJ9IUCjN6U3k8cQMyL89PVL4ITK2PyEqlH
         x6h9ylKO5cfixdfAeveiwU+EdR+ORiQNNOLTVkbuIn/tbGqdcTatE4HXKtVjpsXIhQj6
         CMEFhlOazKc+931Wm23AyQkNfJVLusD+e056WSI5q9+Gg/jD1p8/MIs4KlgLvKD0H6om
         69aw==
X-Forwarded-Encrypted: i=1; AL+hErFMFbDp2Gf245QNayaTbSSmNDnQkCvXLvP0iq94XpxjV47bmSV1WUsrCNl2LLBlQlSK4Hw=@kernel.org
X-Gm-Message-State: AB4q+uEB4bGYPw9HnTGuMBMvfSz16jo+s2OTgOpD+pNhEeBoA+EDg3tG
	C1WFMlx3ak643ajhGS3PfYLbvQoavRYmrsQ8qHdKhqHC0WWASYcwOU0l4sSU8S4WZS4GPyUeXRF
	VVuHNoe8=
X-Gm-Gg: AZFdTZeROfUJkJlymv48XrlDwP2txJK3RVoXpegrG8G5r/Ti75vWEyCRZsHsy6L1izm
	sZ2h6JHSKHDZIvZgS5lBHaBEnAeRexga33cUyKyKQit0Q23g6j2TI7/bTrwO1eeimK21M8ZYfhb
	1JdolJKfL6/UNo8UqL3CT1vHYxu+I31nUDB511Zk9CfFdE94ZbBC8Cat6kCgcZ9nu14RuqtkE0S
	dnhsc1biuT+vZjvste3q4y5aGE/oyngYe0CuMIopx2C0DtJUiuBPA0kwuGIbtf009VH8kgR8E1o
	elPCBi8nTinWYNmv+7ISDO+YgAeVBn4hDIbh4IHKtIgAYqyhk62E47zhhyP1XWYsmU73RhZgMBh
	ZXGr/MzClv1/yF5oiP6BhPkd9Mxi8QUOmPTJRKjr/mvVInGyGhHi+Y5484Owbod0tXrj1yftF5g
	K/BzqRBQLKIPK2X/NpcCIuIbl42Nqh7p/sOTLiMSpUQAxSXK18QhMvxkniG0HdpE3wrwMOS2a8L
	pEuRjRdS78nW/ck/AzHbWjrpiM/mh0g+rBvSsrdsdsOFjTNfASySD96p0eOTKZPuoOjnzqdXQBF
	o5VKxanL6XB/D7rAhHEInF5vV6buTMb6cKF5Dd9L11xgWnY2zkGQkIamTIgo5mhRgft9ru+Dq9D
	CmL0K3klD3P8+kRB5iVVDAB6p5w==
X-Received: by 2002:a17:90b:3ec7:b0:3bc:188f:d875 with SMTP id 98e67ed59e1d1-3bc188fdbdfmr12647087a91.66.1798549434946;
        Tue, 29 Dec 2026 05:03:54 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm26176353a91.15.2026.12.29.05.03.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:03:54 -0800 (PST)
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
Subject: [PATCH v7 4/6] ARM: sunplus: enable SMP via PSCI on SP7021
Date: Tue, 29 Dec 2026 15:03:09 +0200
Message-ID: <20261229130311.189856-5-ag@ffroot.co.za>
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

The SP7021 firmware implements PSCI 0.2 via SMC. Add the psci node
and enable-method = "psci" on each CPU node to allow the kernel to
bring up all four Cortex-A7 cores.

Verified by boot log: "psci: SMC Calling Convention v1.0" and
"smp: Brought up 1 node, 4 CPUs".

Acked-by: Qin Jian <qinjian@cqplus1.com>
Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 arch/arm/boot/dts/sunplus/sunplus-sp7021-achip.dtsi | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/arch/arm/boot/dts/sunplus/sunplus-sp7021-achip.dtsi b/arch/arm/boot/dts/sunplus/sunplus-sp7021-achip.dtsi
index 493d32357e4e..b73cfde7ace4 100644
--- a/arch/arm/boot/dts/sunplus/sunplus-sp7021-achip.dtsi
+++ b/arch/arm/boot/dts/sunplus/sunplus-sp7021-achip.dtsi
@@ -24,27 +24,36 @@ cpu0: cpu@0 {
 			device_type = "cpu";
 			reg = <0>;
 			clock-frequency = <931000000>;
+			enable-method = "psci";
 		};
 		cpu1: cpu@1 {
 			compatible = "arm,cortex-a7";
 			device_type = "cpu";
 			reg = <1>;
 			clock-frequency = <931000000>;
+			enable-method = "psci";
 		};
 		cpu2: cpu@2 {
 			compatible = "arm,cortex-a7";
 			device_type = "cpu";
 			reg = <2>;
 			clock-frequency = <931000000>;
+			enable-method = "psci";
 		};
 		cpu3: cpu@3 {
 			compatible = "arm,cortex-a7";
 			device_type = "cpu";
 			reg = <3>;
 			clock-frequency = <931000000>;
+			enable-method = "psci";
 		};
 	};
 
+	psci {
+		compatible = "arm,psci-0.2";
+		method = "smc";
+	};
+
 	gic: interrupt-controller@9f101000 {
 		compatible = "arm,cortex-a7-gic";
 		interrupt-controller;
-- 
2.53.0

