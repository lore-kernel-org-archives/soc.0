Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245747;
	b=kexCXVsUiyLGwhmpblcpr7lLOrxLlDriMJ/KrQIuFeumaJFm0SNea9oebVgkTEwhsr76
	 bLhAhhuy8AC2iosOwRIw7k5neazUvhaDQCrTS+mlsMNnDEyBVdpSRuD7wbek5UFKK3IAs
	 IdsB2UyC7ABFkyyx5rR7OblUHQR9ln362wdUpSC8tdtfwzr1rhYfhOfOrmRgAIPirAa+D
	 c+gQJGAk6RSX4QZbO6ioc9FTHCViX0/PGVWgsCsiULxaxF0ssyLOyYkOXX5mTILdOCDp7
	 gAJu8I38mu0Y+cvIRlfzWys7BUo1xD5VdmwHBZJK6UYMGi7gleY1fIwkVNmz7VxE3uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245747;
	h=Received:Delivered-To:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=+V6CuO2Ru8euU39gWUW/C8B+nRTC/6Wh/mE4yK/e0iQ=;
	b=WMOrKNzhVQAkJ6/aePJ8PEK8ZkGSuIMpGI6FYUNHlaBkaUWcbjRjs7yUxTvklTrb1LSC
	 LXB0BgSfeK27/vQYx15SicI1MPKnMT5KiJPL1HSR0JZmOiWweRmxhmkZ/NHl0nsOGmeJM
	 D0sZi3VVhRDXBg8Q39362HXylFabDtfSL/uc5mLO5qr1F34kxaiq9iq+8QFG/NYJ5PJmj
	 nBoTV30O58Hzd1WuBCpm8Ts98EQ4XgR8gzQTKSEiW9aEcdB43MBM52fqXWRAZdbYG5aGw
	 VfI993+3oE4KoRdTll482F5gsnJD6JtDsDsalsVay5lHdZuXy5fOCLeXWlv6dHbxDyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a94YILXO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BEAF606A327
	for <soc@lists.linux.dev>; Mon, 14 Dec 2026 10:55:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a94YILXO
Received: by smtp.kernel.org (Postfix)
	id B2C611F01565; Mon, 14 Dec 2026 10:55:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EEFC1F01564;
	Mon, 14 Dec 2026 10:55:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797245746;
	bh=+V6CuO2Ru8euU39gWUW/C8B+nRTC/6Wh/mE4yK/e0iQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=a94YILXOyODZ6BRtvNhcY+jTdjuMHnazjmNZch8KF5EYQRSpyklO2UAla/7KxxbrJ
	 nYWsYOCahFy7lVqo3t3jUd9ffzmIaGfLyd595+tHD+fyiXxCnfsd/LBOQaAdbVxTHB
	 uBAC3IMRGlCrjPMFGysbVvvPP5WYha31ZXVfIj0+Y5BWbB+K2uVv9R478A7DVTLhKu
	 tJrpYYzb8tBGnoQMNBTFzHKn984dGVTLVtbAZjFWxIaGE9fYh4bupdFt/9nmDKLR+I
	 ILf5JgkEDI79FYJwPM6AktdKlVpN9GEytS6xbRZGeq/QCIp3kaVBbJJfEftldSUXtw
	 kSqf+oCWWCIyQ==
Date: Mon, 14 Dec 2026 11:55:43 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Frank.Li@oss.nxp.com
Cc: soc@kernel.org, Frank.Li@nxp.com, kernel@pengutronix.de, 
	imx@lists.linux.dev, akhil.narayanan@in.bosch.com, antoine.gouby@toradex.com, 
	cniedermaier@dh-electronics.com, dario.binacchi@amarulasolutions.com, 
	emanuele.ghidoli@toradex.com, festevam@gmail.com, florian.ager@bshg.com, 
	francesco.dolcini@toradex.com, guochang.qiu@cn.bosch.com, Haoning.CHENG@cn.bosch.com, 
	leonardo.costa@toradex.com, leonhard.hesse@bshg.com, leoyang.li@nxp.com, 
	Markus.Niebel@ew.tq-group.com, michael@amarulasolutions.com, petko.manolov@konsulko.com, 
	primoz.fiser@norik.com, robh@kernel.org, roman@amarulasolutions.com, 
	sebastien.szymanski@armadeus.com, sherry.sun@nxp.com, sympthicode@gmail.com, wahrenst@gmx.net
Subject: Re: [GIT PULL] ARM: dts: imx: updates for v7.5
Message-ID: <20261214-radiant-fiery-marmoset-a0b30f@quoll>
References: <20261130165902.1973937-1-Frank.Li@oss.nxp.com>
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261130165902.1973937-1-Frank.Li@oss.nxp.com>

On Mon, Nov 30, 2026 at 11:59:00AM -0500, Frank.Li@oss.nxp.com wrote:
> From: Frank.Li@nxp.com
> 
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/frank.li/linux.git tags/imx-dt-7.5
> 
> for you to fetch changes up to 46b52e09e7e51f545d31732a554832dbc634ab9c:
> 
>   MAINTAINERS: Add entry for Toradex boards (2026-11-30 11:31:25 -0500)
> 
> ----------------------------------------------------------------
> ARM: dts: imx: updates for v7.5

Thanks, applied

Best regards,
Krzysztof

