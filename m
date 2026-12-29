Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798549422;
	b=dOz76hmJMc8MzJMkgYJ+GF2N8TNDvwJVCgRKwAAAtDVVud4orOEeXg0UhtQUgn7ZIgKP
	 6j4bg8cgQh1rhD7nEBFxbfl+qXDLKPhgU/GjAgJq8zDLHrBrNBonD593LVyMzqcpZBcrl
	 jWP7m9+U5Sa85vGcPkuGoV2uHbZsHepqp7E3H2a3IJdrov+awm5kakD8KUgU41mp7e2Ok
	 nRgV36XY+pWr+PNeGas6CdBbDi8XL+UsKdbhxWgihirN/NUMJA5GRkcsr9DjfwnFyNxWq
	 MbZ2WWpkKQq8C4GoJ/jiZiLDtla7j8Dz9Errzsfi3KYcQ9x8JCXX9N2cb1YFqyJa2Ag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549422;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Aw9AWYdyzqhFdkMYFsdZm21SFP0/AfTe/74ijrRPYhs=;
	b=po2h8cpJJfzg2HR1wzQKYFLpD4py9WSXzjEXO57fsG9DeKzi+AGJBn3f+CW1Sv81rv6F
	 DRGgagnAaj1sPF3kK3VsN8j134An0jPHE9/ZMmlqHywIAHozaLL4cVgmI1mB37Xi0HZo8
	 emhvHeuZq3kVdERhIkVkuW843TNdkNQBxUMFRhGBd7Keag4noxrB1sRtaETzRzyc4+pFd
	 SEa55phhuw5AUKj1mxLNBTYXkK7Qf9eC1wtGVsLKS7kB5Z3YrBsnyUJyzuOYgMRgqp+io
	 OEUcbdNdOWn8p3OehaXzHqRTZF8vIDjqnSCb2GpjhgoAzH5tTqkqu+ethpqxrdgWIbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mUrlEpA1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A014606A684
	for <soc@lists.linux.dev>; Tue, 29 Dec 2026 13:03:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mUrlEpA1
Received: by smtp.kernel.org (Postfix)
	id CA7E91F00AE7; Tue, 29 Dec 2026 13:03:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798549421;
	b=A0jRG8JUImmdXazHGJqzaGOLTnfGjf9mlPnewGrv7sX9uFszDzntVEADIt8gXO5yV0kR
	 pYVnq/v0ZBMeFlNOVXCfRqznvKKM4P5ZSlxk3raK9XKFVxxcS54SMCieN79knFjgzvXp7
	 Ue+iJ7JhpyUuZLcJaqwFPHGSIiZuakNiW4y5nPAzKKXwpMhlKwSqSUYrvsdwxIZlLfuvy
	 Kf2C1T5bUaygB3pZ9V8ge4KoCHdkLjxYEpIcYy9xxXO1qTBNw1Uod0MxOnIbuqwhV0g5q
	 Kp/NJSeGbrMunUQivt8tH1F3XbFtIad2uBv+mRJYgDv6HSi/9wJK25lrb7OWD9cVJ9w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798549421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Aw9AWYdyzqhFdkMYFsdZm21SFP0/AfTe/74ijrRPYhs=;
	b=E4SgNIvAPUKT04ZHaFbHTYDZrUlwmc3geUzBTgEoFhu7fhvrqY08RoZm9TtsyBRwJhqe
	 h2SId/MSHyKog2xKD+59ZSO/pyUBgJLZGuWh3pkFdeeWvl3VVEyB5UkkBFW5bGyo9fV1C
	 PM2RkuFhGODewPJfDPwjEfJLQFJUR2vihEuNWSS6YQGPp1qPLNhbBS/OWkttCbRsn5uvH
	 QnmacffzHyVF/5tRfoVYnC6rXk3q57jAPLmbnWupgwb+AxtFkmkWmLlh4z1JaR1QI01Cx
	 it5hqLxpkFvYO3Aa26NVcrrjCDz7J0f2SAfWIherj5YTT4rYWjJvoh2J0VBW2XtV1VA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mUrlEpA1;
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 374071F000DE
	for <soc@kernel.org>; Tue, 29 Dec 2026 13:03:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mUrlEpA1
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 374071F000DE
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bba3b1ef79so3322808a91.2
        for <soc@kernel.org>; Tue, 29 Dec 2026 05:03:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798549420; x=1799154220; darn=kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Aw9AWYdyzqhFdkMYFsdZm21SFP0/AfTe/74ijrRPYhs=;
        b=mUrlEpA12w6KDwFcKpk9AR1CZMoF2UU5u/4Sd//ys3BknNqQdAg1SMK+P31jBjnITZ
         AUeu8bqxHEq2DrLGBMqTPVcgLqwnxtSzVWpnrtz+stpgJrnqa9xvFOwiDyl9+L4hLh5W
         jfXoVJsyArR23LKYOTlf5rH7LPQM3ikUcXjedtwkbOTPCHwwcotevqPD4R5u6k41Kvx5
         93KbdtQE1wp5gfBj0A6ldGEpKyv8u+TmDZsQbOj5bPI3ZidvLNbhLYhf+M3Nz0SdkZVj
         2tEXXm0SmS446RU5CxADA8xCL3vhx6Utoc7Q1dnjzc6KtCbZGZMniepOCNuC9XT80OOU
         G7Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798549420; x=1799154220;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Aw9AWYdyzqhFdkMYFsdZm21SFP0/AfTe/74ijrRPYhs=;
        b=bw1LZ2zAD1RWuKvy3R2Nbc5wo1Zs+7qewPdC/KXtMmRh1W4Co5NdOdLDBggN+4zKdm
         Th3dsP659nT02UaAiycWMH+vqjP3GVxTdH7NJWSlyFmGVWdgEct5nPU5Bsl0B7mZhB6J
         tn21jUi7SZ/0ZCRYE2jDfWPif9/sxLJzciNdl8DY/UrvuRwblfcoAQfE3ecHYG6mjw4G
         ovXjiHEKPS07SvezmazmykDZFnpYpsViAn6CQhOT5M07HK+OgAaa9qZSPtgztZFZJ6Wf
         qAyQsN5CXUADT6u+RhhtAlxICGRyCZAvoWr+ptDq3rdgnki7EJ5wiqwb4g+QBUCverN6
         HROg==
X-Forwarded-Encrypted: i=1; AL+hErEaNyQtZQfloWUK6S/patUefUmCMgoGoAHZD5b1enj1+RVm9LtCWa3Fpu7YgDQC5xuhohk=@kernel.org
X-Gm-Message-State: AB4q+uG7vXaG2jVQOQ+Zm7szW4Z5bqtnud2eNolFqrtb3nrf36YCJ5V+
	2WnIhLGf0Y36elxEbQ+n21vhvBk4odid6s02jUX37dLJVEphSett65fIck7Zy3tTe60=
X-Gm-Gg: AZFdTZfDdZvVvbY7dOdCiawx2stHvLENNJF+6CzOBoQN+mn8/UQ7QWJrJNToSSo2tA+
	WesUE+BDBLehGYGY2waH/w3hhaI//kit2lSWvsNmARupdXv+jQY/bNEJjYzqsLO+ojDQpe7Wk6r
	iDHpREWKzcg8l7V9YHo24EVM1eeC5OvIBLHq4rYKZjkft0g2hvgc2cJhviFn9TMX60r5EBovUXq
	3m8WPlGD5c7ReTEBiNWQ4oM8tZuHE+K/iTiw4VQUg+zBjON3Wpa4JeJm9o6muJ9TV7qlJvdVHRK
	o9Qh3f5HUuKvNS5xIgHupvP99xfcxYPsvDkr7GV9DAlakBgU/WdzRImrTe67zfIYmF7oPjvE5u6
	zIzVnrLHnNQ5Ojs5HoJen2McZB1GiGBhjXFUh4NJQk2S7C/rSP/wZIjBsU7g3XvKxSfodSJkAdC
	htM9+G6DJY8HztfwFZrVSqIkPLYeWzWNa3+x9q9/2vnTwdlk/GzrQTQyH2Qe9L8CoRzwvY3eDbR
	UXW06kGKovvPp5qUupNZcnUAAUfTXb9UPMphNvuTDE6K0erWna92h1HC7KNN7pI4jzaQ/O1/eOB
	eR6uguGb5UHXz7Y5nXgPgCd11ZIlEgMxYsOGJtHrQaGtMcvI72XqPpou6bHt96iGP1s/+yaBcbL
	V1UqU
X-Received: by 2002:a17:90b:1a8b:b0:3b3:ab75:c940 with SMTP id 98e67ed59e1d1-3bbbb44f27emr19032912a91.18.1798549420491;
        Tue, 29 Dec 2026 05:03:40 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm26176353a91.15.2026.12.29.05.03.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:03:40 -0800 (PST)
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
	Andrew Gaylard <ag@ffroot.co.za>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v7 2/6] dt-bindings: arm: sunplus: add Tibbo LTPP3G2 board compatible string
Date: Tue, 29 Dec 2026 15:03:07 +0200
Message-ID: <20261229130311.189856-3-ag@ffroot.co.za>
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

Add tibbo,ltpp3g2 to the list of compatible boards for the Sunplus
SP7021 SoC binding.

Also add myself as a maintainer of this binding, as I maintain the
LTPP3G2 board and its DTS.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml b/Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml
index def7d0cfeb31..8ec006576f74 100644
--- a/Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml
+++ b/Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml
@@ -9,6 +9,7 @@ title: Sunplus SP7021 Boards
 
 maintainers:
   - qinjian <qinjian@cqplus1.com>
+  - Andrew Gaylard <ag@ffroot.co.za>
 
 description: |
   ARM platforms using Sunplus SP7021, an ARM Cortex A7 (4-cores) based SoC.
@@ -22,6 +23,7 @@ properties:
       - enum:
           - sunplus,sp7021-achip
           - sunplus,sp7021-demo-v3
+          - tibbo,ltpp3g2
       - const: sunplus,sp7021
 
 additionalProperties: true
-- 
2.53.0

