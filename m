Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796218645;
	b=WJMyCOJzUB9LEDM+Sjn3qHiLnnOPuHDiiEz8otqh7OpLyxn5ZXggsxUVQDCBs+jujxkP
	 A1pJbqOgnBJnu7Vdip2vuihWYK07IuUGgJ6O7FrejB5a4mIKjtjDb+dCJ3AloEYLyUVyY
	 EUtOmVjhi+eqezcWm/764XKI+PW7fLeqnvaTY4kbRVJ1Fsy/5l61phxj/kMjtR+JgLgal
	 j7Yr43r1y62VWi4VzTujkOAdyZvcVDd0hUCsAGMmQiZ6z3UFhpJQsaNXH0LisHJMK0WLZ
	 EVDVXCHBJx6/1jgy/i0LaX3mbwnKSYqEEw9/9kDIxulfdNh2BBA2IBhFt1yizbhPTpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218645;
	h=Received:Delivered-To:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=EvIjr6vahRL72AQX+UgWLoJrInuhptLphCUP9yvH+iw=;
	b=ZIZGO6RNjKvWNwvm4h4tEKF/kAk2Z7Kjgci0NJAf26nBoCtJvKHUUpY44B3IBXIp8dhl
	 GSlZvp8+C2LSq4wO/hkStoBAHiyZx5lDoze3rG73jWpTLZ6r4l2q7rkhxtUXNekHTKbAL
	 1fQi1CjQb+exb6XbfjxDPHXgd9SHXDr7KFd9ti7ULdfjq7x5x9WvIlgmKUsE6sMSkxCV4
	 oVE7iO/0RUPhSHPxHc5OTStr0P8DKQaBF50J8XFgmWFKowtdkoU/sBxz2CLCaWy+3UW87
	 A+qmuZSu+hTAjdJblJ4HZfLh6wyM1rkRirIZCiydgDAMj+OKq86CAICi9iSiKCEtUcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QNj0h5DQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0F5E606A323
	for <soc@lists.linux.dev>; Wed,  2 Dec 2026 13:37:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QNj0h5DQ
Received: by smtp.kernel.org (Postfix)
	id 6F5851F00899; Wed,  2 Dec 2026 13:37:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 305BB1F00896;
	Wed,  2 Dec 2026 13:37:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796218645;
	bh=EvIjr6vahRL72AQX+UgWLoJrInuhptLphCUP9yvH+iw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QNj0h5DQ4Fs4SZARLbLBhNule9kl+OGP5yXqDA4IxOJGFSzrKKxOVEvurSVLCmcSm
	 tFvlT5C69bBfd+15wg9CqX2CCUDAfCaOxvfTAIETw6Z6AQBxJLkh4XNNun9LWDJHdt
	 OCNEca7TS45v4z9v/EZoxlALVU84/5iU/wjK/4j5X0n/+e5TsLSNShcOP/b/ENVt1K
	 S7cA/fKDv5p8GW6HsoGHF2eVC4IoSd7v9WLMRwwB6rdLpSPPXt2XUw9X48BivOdyX9
	 Gn+k1SN9NEVB0kzH+cPax36b3jnLKlqxXJevPPCcCuXgxfgg4RRsdJ15ntxt4hzSi1
	 Z6rJycO/npdyA==
Date: Wed, 2 Dec 2026 14:37:20 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Frank.Li@oss.nxp.com
Cc: soc@kernel.org, Frank.Li@nxp.com, kernel@pengutronix.de, 
	imx@lists.linux.dev, jaidevshastri@vt.edu, ustc.gu@gmail.com, vulab@iscas.ac.cn
Subject: Re: [GIT PULL] drivers: imx: updates for v7.5
Message-ID: <20261202-inescapable-lean-toucanet-e0c190@quoll>
References: <20261125171832.3067690-1-Frank.Li@oss.nxp.com>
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
In-Reply-To: <20261125171832.3067690-1-Frank.Li@oss.nxp.com>

On Wed, Nov 25, 2026 at 12:18:29PM -0500, Frank.Li@oss.nxp.com wrote:
> From: Frank.Li@nxp.com
> 
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/frank.li/linux.git tags/imx-drivers-7.5
> 
> for you to fetch changes up to 398d92968e2c35be7788df3885ab6bd885b0b6ab:
> 
>   soc: imx8m: unregister the soc and cpufreq devices if action setup fails (2026-11-19 16:19:04 -0500)
>

You have a conflict here and Mark did notify you on that. Be sure you
don't miss any emails from him and paste in commit msg the correct
resolution.

Best regards,
Krzysztof

