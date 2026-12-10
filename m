Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895700;
	b=rKPPfqrxF4QdZsIA/wpkFPHuMfDwQwpxkoinSpq3ep0tW36cVRj+qhQWRQQ0k+sqDErN
	 xHKykMH/wkEDdxuW76/Q4mDCVBrsVkev8va3VNvCkezpO+xzZTyTrFtW3uW8K7/S3kfPF
	 QH+Rt6fqBSQEsUv+nsszMpot1FlduUWOixnYz31Af5M4dZ1BHwnfsBttw2mpFJ6fvkhLO
	 fsiuuSXvUidqSGzpdkalUnSlWir3VDkh4H/Mqt4KHsl8GEUAxynu7GRHltuCWt+Lds4Jv
	 0ta6wCyXEPld5Wq6yqnTCvtIJZ/yxtFkvuosXUqdVFKLbsir/RAgWmUnF51hs0VjDuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=E4XloFoZQ2Gfs1j5eJPxI1dWWs0hdXxfb9cSkObTqOY=;
	b=0hi3k+6m/oogWd08ulGdLbOtCY6XmD3RRFQFbMO5LCp9CKvDqR6tgrU8eaImFXi4ap+V
	 9M/OE9UdxaSHPFROKAgweaBsBlPBI8DXOGHliNQDXsZC5j7hZyAkTPMh3h0TT+huY5uMy
	 k9AlQ8Q1f5Wq2scbIlbF9Jgwl3eFXywMk0DGhlCsYgZJhn/gLsGwVyoQOr9xpdf62SACk
	 VcDs+OXIdu8RGjul7KCXuTVmHFBK+Erpy82WgEm0uUYMKg3qeZztDBMak1zlNp8ul7Ykf
	 gqIfE8MLV3+Fj4lhz/9y7zTlqyZwfCKpORuTzXKm04CrbMuyIdxTcr18QgwVxwmR1Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ibVmlSOp;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6F96606A325
	for <soc@lists.linux.dev>; Thu, 10 Dec 2026 09:41:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6F96606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ibVmlSOp
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f19728fa01so11055555ad.0
        for <soc@lists.linux.dev>; Thu, 10 Dec 2026 01:41:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796895699; x=1797500499; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E4XloFoZQ2Gfs1j5eJPxI1dWWs0hdXxfb9cSkObTqOY=;
        b=ibVmlSOpHvdypflHHP0G8/Dc69UPfzO7e332OipjGbXAgjxVzvsxXRQhrW+1GJacMl
         eGvK9kBFW5rfcgPuWkU1YKtgJv+QJLearqyaDeX6hZAjNQ58kEqRZi1+ampYndZJyPmM
         oZ/YA1d4QFZOenzkYI4LJxuMbm5onoJuaccePe7LV+XtHAT/CXD8PQii0rZqbPuuo7nj
         8SqC2vbuJGoeejzfGz64biv08SzIez0TUbbib4Cm+bVVDT3HkrUKo3BWfn9d4suDtxMX
         FVMClhPxra5nnyTVntyQYRrECqb0JildEtMU71DH+oiubOVzo1qRxGEQlU1wAfaUy0Wi
         9bXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895699; x=1797500499;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E4XloFoZQ2Gfs1j5eJPxI1dWWs0hdXxfb9cSkObTqOY=;
        b=W/VpYZ5PUIE8UstVXY8DnAJtylbV0Nk68RbUk1T3wBYCBHcy1Qq6V366WBYOa5mrLf
         c7dYRiGcELq5f6Yle6GcYmBJ9Si3WWjf2zM1D/bo/StjZ/vHAjvFaP47okQb/5INrN42
         ZXtx0sSc4pZyLvs+GJJ89YJZEdt5Akd1ybCaXJK126aU1HBYpF44IeAN95m/4azW3MkY
         a9dC00sJkjyaOZsEC/60Qo4xm/mUqIc0VsJAFDfwCPFpTvbqjf3tw6cuthaIK3KBrmWY
         XHO3TUYnkVDj32ZcJUw2Jk8JNNdMbFD0QrIgsE/Fjxxc6PFYsXemkAzxshF4ZeaC/GSG
         D5Fg==
X-Forwarded-Encrypted: i=1; AL+hErG19VD9Z8rOGePUf8iwXhwjqCBlxXVMfsIeyXubTbP+qDULjzlDrlQH9bA7nIQtYascyxY=@lists.linux.dev
X-Gm-Message-State: AB4q+uF038+sOxIgWH5HbmTwPWiLtf4AjXQetU3jHqFaHrVFKp7UsO7N
	cZaYeqLwiVOczvn6M/TxU2zAYfmq8EeHAsHV4+HMKhTiMZG2SiSKmnsAzgo7T/ZCyg==
X-Gm-Gg: AZFdTZcZMww8k6Eu3HRzHzBJTNyLlxntbW8tEO4cTiZ4vmXqjzydJ1kUBL1pAQC6fra
	rsPzjGDU7x4m68pvK3UKaVEoMGkHxPLaMLkO+QGq+5F539V48WT2sTI3ywYXANLqelNPvM3q9p7
	a0Pw/pheSXKVZ2cEj7Sojp2BWIzlQkS5a9C2Rsew8/nzo7FYBsLZM0Vg5F8fotmh8Axumnqu0g4
	vL/lokYFojVpog+ErJlrXMdkE8eFqymL2elH6t/ctU3q0IvMPZ+RkHlsB17DpYLR9oyhw/efAmQ
	IsUFjVf/EBoY5hCpgX9vZime5Fcde6LYx+RVc3DzPWuXe8msJWhg+kuRJGon5dt+IsvUpKWdqMA
	w5SfA6d64tWVeVa4IyA8DGeSWQm/BDp+aSDMDLHxOBMDLfp5OremfUmyxJAnVWEiT1716jXoz6X
	xMFMym+3ZzKO4KJrqWN7+Zo2hUzTHyqL46We04sG/9LNKP3E9NXnt50vEGeGW4lAvqxgbIzINBi
	eOuKf2pGsvBmbVYtfu9JTpiR51K070zWhD4Rd9dVd4Lc0OUZPA1l2d1CwgCmZNXJvDBEQT4s7G3
	YJmwY9YNsVPP4rLteiFVX6f8kA+76pmCSgoR8tp+Z+CSgWcaS3RLM6iwLyjaNoUWcEot76uacff
	jeRAyKvCIIdvDl+OnaJM=
X-Received: by 2002:a17:903:32c1:b0:2eb:3599:aa2a with SMTP id d9443c01a7336-2f42c53be18mr63404105ad.56.1796895699038;
        Thu, 10 Dec 2026 01:41:39 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331931sm35593065ad.11.2026.12.10.01.41.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:41:38 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Will Deacon <will@kernel.org>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Linus Walleij <linusw@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Matthias Kaehlcke <mka@chromium.org>,
	Robert Nelson <robertcnelson@gmail.com>,
	soc@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64 platforms"
Date: Thu, 10 Dec 2026 16:41:32 +0700
Message-ID: <20261210094132.870763-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAGb2v67yz2bZE_fL4zDSgig0mDjmz2bqXROiTvw6MCorwK--0Q@mail.gmail.com>
References: <20261202103853.3885406-1-jjc@jclark.com> <rn5onpjymzbdzemuxa6qd7jbm4kpm5stpqv6z3mtozizavmmqu@nibvjcnwtu7h> <axFXhmo9SIPVT_F0@arm.com> <20261209080241.628879-1-jjc@jclark.com> <axlxU3dL_SMTyOGo@arm.com> <CAGb2v67yz2bZE_fL4zDSgig0mDjmz2bqXROiTvw6MCorwK--0Q@mail.gmail.com>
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

On Thu, Dec 10, 2026 at 17:35:54 +0800, Chen-Yu Tsai wrote:
> The problem with CONFIG_GPIO_SHARED_PROXY=m is that USB when builtin
> scans and enumerates everything, and if say a USB hub has a shared reset
> GPIO, then the onboard device driver is going to request that and get
> deferred probe. The USB core then fails the whole USB port / parent hub
> probe, and retries again (almost instantly). This gives you an USB message
> storm and probably never gets to mounting the rootfs to get the shared
> proxy driver.

Hi ChenYu,

That loop is what happens on the BeagleY-AI, and it is what my
onboard_usb_dev series [1] fixes. Maybe you could test it on your
board?

[1] https://lore.kernel.org/all/cover.1794018128.git.jjc@jclark.com/

James
