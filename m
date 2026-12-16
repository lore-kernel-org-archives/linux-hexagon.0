Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797406385;
	b=QCzboEjDuE0lA40pijqhO/ZU84SQTBsDSIDFV1LRj3CfEG+eZ0ABh8oiXeY99r8duvR4
	 yFPje7HLmcOSCvqjcMM3FJXDUUiLgD905ICItIp29sjo9WzGKHOJMaQ26f/VIB638QVWc
	 LId8oa0k3spzz9qSXBLR8BKgXsnahIbuLx0MppYyHoH6acO7EO/uVo0fs5lYe9GtxFolZ
	 gxBqfsRKc3H0LK5LCsr5tUx8Jy3ulPgTDrK0kVNlrI12aNFF5Vlsj4ZVuPlhpDF2zb86O
	 6xkmzhi5Qw/Eos1+6ByRMv/525tPODXa63K64ZASpk8a9PB5rb40Ezt+8gEQyB7/7ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZZLwAjQ5LrKxXmdPnCndjwK+7txur1BAvopc0jh91VM=;
	b=JeimQzpQsO6e24qsm+xAgTpNHa7IhYrTs6Z+3OTrE3iKoKcCDSvsKXzt7OP9H5RIJam/
	 M+nyCVU54LHgMJ5GospJhFE+Wiv2kxAAh/z64FAS5uMvv9sGhaURiVlA0GoUJHC+MAjsm
	 Vl5HW3K/py/QI7hyfM043avcY9UhOkt+jYDnOGOhM+yUhjAZ4I+rSnoVdXa8SyRxrxqCi
	 /Y4n0UIy0RswEAd2WI5atZruCjio0VqGa864c66vouAVhXCjhEA2lTqYvIQPW/CsbOcvy
	 ipcO7GUCvtTvim4qGymvyHElzAmybYpDw6as7enY0HjbgPIc/krazraAVKXmFdNJaYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EGj2QVpq;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC8B606A31F
	for <linux-hexagon@vger.kernel.org>; Wed, 16 Dec 2026 07:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDC8B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EGj2QVpq
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so802132a91.0
        for <linux-hexagon@vger.kernel.org>; Tue, 15 Dec 2026 23:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797406384; x=1798011184; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZZLwAjQ5LrKxXmdPnCndjwK+7txur1BAvopc0jh91VM=;
        b=EGj2QVpq2hBJKfLgwVVdgrZxmZpWaZ9Xzkc1+0K6+xStCP6tyvukzeuTyihJnbnG9c
         xY4OGgldN/TWbbwGmB2hMiWiKtuEB8CBn4qbNE4yi9CjbZ+Oh8o6DIWBmxZmT2WGN6su
         wOsWV003FfX1EQNMlUUkLJ4iECzaBOfXsKKQrRKymjr8vKQqnv5ANZW2HxYIg8BW6cep
         n8WBY/ee/x+prqiLBGhBq2QKErnrWWVG4eInI/6dpa5yRtU+VPakqd55Jc2Y6RjMrdcJ
         PUWQpMfm7D80BrsE3n/flMFek3Df0Yynzk9fAyW1iizryIqXmW1IMy8fItLCj4wTM8fy
         kxMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797406384; x=1798011184;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZZLwAjQ5LrKxXmdPnCndjwK+7txur1BAvopc0jh91VM=;
        b=IB+XqSXpAg15pf0AMZC3S90Gx98oXRIVsWj6D8MXqL6tONZn7++B1nANjNfLnDls/U
         g4ipP7P6XggeqnumJ80AnRihpLrPMiIlDluUDPJLEEYta+joNP7ipGt2vHYu48tAAkIQ
         LOpmVJY9o8BWDBtbHdMhjbMzZEVmJ6d0+dzZQ25YwHzgJwqIWYNhHpyfm2LnQtrEpZJ0
         CMNzrKO92+/REdUzt9UqLxmQ+KcrKTXdHdHg0Nv4acbdXd352PfdwIV2lBhdFIbNoLbb
         3xD/UTylWxrdZrN3hzbozvvHTJim6Vnn5CfGsXnOgiGQE8SCLeemAItBlplHQ5V/HeZh
         WSZg==
X-Forwarded-Encrypted: i=1; AL+hErFlOkfV84MzJGrExJY9lJ0/2bci7nZfVkrv0mtT3ebQhGbI9GlXGnarF/vsRGEQmr6RoQV8vYdL8gv9uNn2@vger.kernel.org
X-Gm-Message-State: AB4q+uFMaQndpNYkXiR9odoCqIqV+Ur1Ejp3p1eIo3080Kh7esbG9RQq
	bn7vNvDoV1ZVrLu/iZXBxhtaPTFF9XDtcJoPk6vYhtqJKBQ1/cbIcycm
X-Gm-Gg: AZFdTZfKWoHzhTBl7olg9fPHVX9VP2brdmWntUFzsFLx3Zs2ChHWIe6Vp8oUK8nCFTi
	6Q6iiXzGcX/BzbjVtf+slI7FKdU64jbHFAhnVAuKbFRy1Ia+4fpB5LPo5w7fMYOewBXQupOrawS
	nxnmxoChJuvb6loZ+ZJEwSd+fYkNXhzhjifwNQCIpaQKATSnw43EMnd3XjFd4y5GU+kOvyVcqpx
	yhfEnZy9swdHGAWPaQB4YS341EANnXls/d9FtPEmoVrYPnOacqys6ygFwB0EQWY6BuGEmHt0dZi
	rKpKlcY48z8f6lPkoTydP2j0MHc+3FSMqYpP9srG+by7h9h3jOXaEGQ4Eesz59iorhvbl7YQWYR
	rwrE95bLFWwnF9nO/0B3YBHIqktvcZc9WQehEaPVqJaCyfitr+jLdeediaAqLgs/R5ZwlSRyj3Q
	s7vrREPRr8Lc70eAJnEdUQTmVFYgiS8apXw173wxsgWkclSL49QSwgrqPO2QUXn0eJWeEifzfyu
	vlh/gTobBaEqVOvHYrSr4k9NFkjgxss/w7vDIvaItKD4TSQM3qujAPnWvWEiXql2tcxn0oI0ba+
	+c3UQAzVPV8y8mYnDslRaJCMd/b4tQ4vrBTXasRhVEhIpnCr+RPwPt8=
X-Received: by 2002:a17:90b:2681:b0:3ac:adce:60ad with SMTP id 98e67ed59e1d1-3b945ee5361mr1511931a91.22.1797406384205;
        Tue, 15 Dec 2026 23:33:04 -0800 (PST)
Received: from arm-a100.. ([140.112.28.118])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm7703958a91.0.2026.12.15.23.33.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:33:03 -0800 (PST)
From: Tzu-Ching Yang <shingekinocore@gmail.com>
To: Brian Cain <bcain@kernel.org>
Cc: Brian Cain <brian.cain@oss.qualcomm.com>,
	linux-hexagon@vger.kernel.org,
	Nathan Chancellor <nathan@kernel.org>,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] hexagon: constant-extend head.S calls to out-of-file symbols
Date: Wed, 16 Dec 2026 15:32:55 +0800
Message-Id: <20261216073255.2802636-1-shingekinocore@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261121043636.1296130-1-shingekinocore@gmail.com>
References: <20261121043636.1296130-1-shingekinocore@gmail.com>
X-Mailing-List: linux-hexagon@vger.kernel.org
List-Id: <linux-hexagon.vger.kernel.org>
List-Post: <mailto:linux-hexagon@vger.kernel.org>
List-Help: <mailto:linux-hexagon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hexagon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hexagon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hexagon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Brian,

Gentle ping. This is your head.S patch, rebased onto hexagon-fixes as
agreed. It still applies there. Without it, allmodconfig does not link
with LLVM 17 and 18. Could you take a look?

Thanks,
Tzu-Ching
