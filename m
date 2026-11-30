Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796075164;
	b=Mmi4hntSdjRUYCmGzCdDTJtfmLQfNxtaZKlQFQEkjNbQDvfbqva5fgTFLv5B6D9EbsbP
	 XmcsBAUKiASjd+DJz9NRoIm/pRmhtxQ1o+oA+ICex5x0SLHE9PyrcZGsizeQvXHcbhL+N
	 W9J5PpLD/yiy1puZhHpyo7oSlralblC893PYgc4eB6nMbGT9Q7GF1LGrireRLZ6oI5mvx
	 ydJJQ1R7J3iwCxG7srqwO0GWz/C6FPqcqHB6CRozR6Mzd3KJSp6LaW4wsqegUNjy/qkH6
	 Ioa/syLitcTqGk+HjfnSlL3XB0hvQbYebA2BiJxpHOe7NFfDbQ6L5HPBMiZet6pdyVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075164;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5MaYo2x4qBWuVvlI+YFAcY6Tjh/4heIfXzQmvgo8Wgc=;
	b=Yzk/q501FDo6azOt8o47H4olMFdu9PI7InG2uAAIN9Zp8DaqxKp2weIzqEBzkXGhf3aE
	 DRpHPouhcgatxOMnGWgKSYF1ndM1zmnNTWlZkKmiXRVqiwoYHADnScSqzlD5DGDodSC2f
	 ddNfhToIP/uac6CU+WM/leVQw4iFzJsK4bd+g/LB+E/EfwC/Nzc0Xiz0Au87R85VlwTCe
	 6ytOQNHSgsL78qDgEJ96KCxKuRqccO+gaQHXXE58Xop5KO4KUS2p/l879o7NaeIloaexj
	 UGzz0zA+2qloHvo3/85KhwpWPe3644qOHvSaxLTJse76MJUw/04nh5RZ18n5bBVqxMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hP7GjmRw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 318D4606A329
	for <soc@lists.linux.dev>; Mon, 30 Nov 2026 21:46:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hP7GjmRw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3BD81F00A15
	for <soc@lists.linux.dev>; Mon, 30 Nov 2026 21:46:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796075163;
	bh=5MaYo2x4qBWuVvlI+YFAcY6Tjh/4heIfXzQmvgo8Wgc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=hP7GjmRwxcJ89BgV9XfAKbnVqOOA6b6vP0VENWhrLUkMn6eOsP+LuNgAOf33XAlSD
	 joVbdKTAnhGTC8cMu29J0rhwQGUWY5JBAn4/LYrt7dOXgK8+A3dsaB2FYbgbw3Bbv+
	 w/zphtFv6sEaLYiWhYAopFd5y8ma1D7KlkPFyWBBQ2UBwH5GfCDH+pAJmN+OkZUzYj
	 TYaEMxRlyBnOg/0KNgrdq8E0XPDshmEOpm8cOsai60HJSSMnPJOdvOrAjAYsXMmKnf
	 QsDjoQIZmYHSiK9AY65OsPZCAsA9I8X8KUUCp9ZpBlPgtnSXf+rA0DwY/MP56bQxeL
	 rqMko4Rb5Y0DQ==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c07c7306e1so9025318e87.1
        for <soc@lists.linux.dev>; Mon, 30 Nov 2026 13:46:03 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHXS9Fr0jaHKgh8tr9KUyLfgV9/TnEZkDVcAC54M7YfmODDyyTq94ObRuaODWDOkEfowg8=@lists.linux.dev
X-Gm-Message-State: APuU4Z9kdVUXUVeBKNMbDa8VFLAZJbeV7AwSIHJBhmnwril5kxjwrSGA
	XJoXuVxoN6SdNonVr0gK5/tkggVEHyWTBTP/nWQwxD9ap1OoBB6o9Q4xzEuK3YZxxw7HcMUbIiI
	QivIeaSBHoGcdCPwFS49S5I7C/k/vx6A=
X-Received: by 2002:a05:6512:31d3:b0:5c3:3e18:a7c2 with SMTP id
 2adb3069b0e04-5c33e18ada6mr3674903e87.37.1796075162540; Mon, 30 Nov 2026
 13:46:02 -0800 (PST)
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261121-at550-rfc-v1-v2-0-b0309d0789b2@gmail.com> <20261121-at550-rfc-v1-v2-6-b0309d0789b2@gmail.com>
In-Reply-To: <20261121-at550-rfc-v1-v2-6-b0309d0789b2@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:45:47 +0100
X-Gmail-Original-Message-ID: <CAD++jLmN1XJXPYSXCdGUKv9Nw2N5zEgX0kE=DHPfeBri2mJZhQ@mail.gmail.com>
X-Gm-Features: Aa3M54o_4SzMuiBCn1VJh3lIa0PKaz0unaLNTLM4Y4JrpF99D0ZgFe0OVL6dTqw
Message-ID: <CAD++jLmN1XJXPYSXCdGUKv9Nw2N5zEgX0kE=DHPfeBri2mJZhQ@mail.gmail.com>
Subject: Re: [PATCH RFC v2 06/13] clocksource/drivers/timer-at550: add SiRF
 AT550 counter and match timer
To: yogo.0917.sabu@gmail.com
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Ulf Hansson <ulfh@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Russell King <linux@armlinux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Alexandre Belloni <alexandre.belloni@bootlin.com>, 
	Drew Fustini <fustini@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-mmc@vger.kernel.org, 
	linux-doc@vger.kernel.org, soc@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Yuugo,

thanks for your patch!

On Sat, Nov 21, 2026 at 1:43=E2=80=AFPM Yuugo Yoneda via B4 Relay
<devnull+yogo.0917.sabu.gmail.com@kernel.org> wrote:

> +static int at550_next_event(unsigned long delta,
> +                           struct clock_event_device *event)
> +{
> +       u32 target;
> +
> +       writel(0, at550_timer + AT550_ENABLE);
> +       target =3D readl(at550_timer) + delta;
> +       writel(target, at550_timer + AT550_MATCH0);
> +       writel(1, at550_timer + AT550_STATUS);
> +       writel(1, at550_timer + AT550_ENABLE);
> +       if ((s32)(target - readl(at550_timer)) <=3D 0) {

When would this happen? If this ever happens then
minimum time should be bumped.

I think this is overzealous. Do other drivers do this?

> +static irqreturn_t at550_timer_interrupt(int irq, void *data)
> +{
> +       struct clock_event_device *event =3D data;
> +
> +       if (!(readl(at550_timer + AT550_STATUS) & 1))

Define bits in the header such as:

#include <linus/bits.h>

#define AT550_STATUS_IRQ_RAISED BIT(0)

if (!(readl(at550_timer + AT550_STATUS) & IRQ_RAISED))
...

Yours,
Linus Walleij
