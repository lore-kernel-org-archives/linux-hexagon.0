Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797643926;
	b=mIoFFazGCq2K3txHDQ7QLP4/NthxF9yNYSB+/ptdD0HlIJE2KXE26G+8OyqlUjUCnwrp
	 6HJfnVvZsdSbktfN/xof3hsVtQS7PVgko3AS915W+Y3o/ZyHrvbrZ3GAoEPdiP9GlPrT2
	 Yx1J4j6XTvRDL8a9GzRwnR2yC5Ms3jGqgENGERiU/V7y8aPW5kNTEBYdscAxh/9FrGvzc
	 WqBQT3RvRMW7yPhm9ZpEFqrYdpJPVUyshGz3KAMZcnoT2Vuap8IO/Txsv80daQNcUhMpf
	 UCHMaKtcb07oNugQgVQfaScHn7GURinE/WVAxIT/BAdK2gwCJWxrJCgamt9xIAIfUqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797643926;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=rbyLcqyySfnMW88NMct8rvY0Ivre0Rh0l5Z401Bfo/I=;
	b=sqGfpr79DDGe4UhhXOppBagXFvjXcMtjyz0GTLGT7BnSyjgZ0nvoHS2gQ8Qz5ZTEsdM3
	 w8Y7Xmsh34QfFEo3sbIPUkhzhiG8BPlJevuc8HGhkCEX+gUMwW5sU65vksh9R3yynbKb2
	 2fcxPApZD6y5P1X8K4jhFbr/jXmHs+6LidDQWzoJOf6i2I2wGImj/EN/7K1JzhGAgVz2f
	 1FuLDzNdAxuHQ+JXhn9OmDwXhEUlJZmwas9AB813HPtB1Oy5Nls9l09s0oBoKec15XCpo
	 bofHbXPWOWkgMn0D8UrT3MORGywCm4T1Ix6iNEsKCfPKejZ2umH3nJBQg3hxCA77hJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UxHd8y1Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5AD3606A32D
	for <linux-hexagon@vger.kernel.org>; Sat, 19 Dec 2026 01:32:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UxHd8y1Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D4B01F000D9;
	Sat, 19 Dec 2026 01:32:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797643926;
	bh=rbyLcqyySfnMW88NMct8rvY0Ivre0Rh0l5Z401Bfo/I=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=UxHd8y1ZVoZTLA2EyoItQMFkTxjRFDNWi++T1Wj3/C1LZXCNltugSfJdU7HDhFpSH
	 hSIWpbh9KmUmV7YWtnxovFg81CTp8r2BqZ9hACtYU/XhE5DNLP0GhmsCdY7nHAN2RR
	 dpVQyOpNyqgcUZa5UwO+APxWFxVSjjSoOD+DJHz4arhgjmK6NxrhZMeVGCUcY28vzQ
	 QMqDrDlmWpEwcCwmFm3vqCdS03HAjrI1QKiiST2qsz/UnvnakKBW1MTwmf3v1FmSC/
	 ziAI2B9qP52UbWUWO1DUhLxuMcs0qj5IFMXo0xdDfRWI5OLMXzCbBh/78EKXRocRw4
	 EzWUVrbvmn53g==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id E1D26CE0503; Fri, 18 Dec 2026 17:32:05 -0800 (PST)
Date: Fri, 18 Dec 2026 17:32:05 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Chung-Wei Lan <zwwe1f@gmail.com>
Cc: Brian Cain <bcain@kernel.org>, linux-hexagon@vger.kernel.org,
	Arnd Bergmann <arnd@arndb.de>
Subject: Re: [PATCH] hexagon: emulate 1-byte and 2-byte cmpxchg()
Message-ID: <d97f90fa-6480-4fbe-acec-ccf3709beb28@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261214200233.160385-1-zwwe1f@gmail.com>
X-Mailing-List: linux-hexagon@vger.kernel.org
List-Id: <linux-hexagon.vger.kernel.org>
List-Post: <mailto:linux-hexagon@vger.kernel.org>
List-Help: <mailto:linux-hexagon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hexagon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hexagon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hexagon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214200233.160385-1-zwwe1f@gmail.com>

On Tue, Dec 15, 2026 at 04:02:33AM +0800, Chung-Wei Lan wrote:
> arch_cmpxchg() always does a 32-bit memw_locked at ptr, whatever the
> size of *ptr. For a 1-byte or 2-byte object, the compare then includes
> the bytes that follow it. If they are not zero, nothing is stored, but
> the return value, truncated to the size of *ptr, equals old, so the
> caller sees a successful exchange. If ptr is not 4-byte aligned, the
> access is also misaligned.
> 
> An allmodconfig build has four callers like this. Each records the
> first I/O error with cmpxchg(&status, 0, error) on a 1-byte
> blk_status_t (blk-crypto-fallback, fscrypt, XFS and btrfs), so on
> Hexagon the error can be lost. Sashiko found the problem on a new
> 1-byte cmpxchg() in the NVMe host driver, queued for 7.5.
> 
> Do what ARC does: select ARCH_NEED_CMPXCHG_1_EMU and dispatch on the
> size, with cmpxchg_emu_u8() for 1 byte, cmpxchg_emu_u16() for 2 bytes,
> the existing memw_locked sequence for 4 bytes, and a build error for
> any other size.
> 
> Fixes: 99a70aa051d2 ("Hexagon: Add processor and system headers")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/r/sashiko-outbox-267323@kernel.org
> Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
> ---
> Tested with a userspace program under qemu-hexagon 10.2.1, built with
> clang 21.1.8, that includes the macros from asm/cmpxchg.h and
> lib/cmpxchg-emu.c. It checks a bool at offsets 0 and 2 of a word, a u8
> at offset 3, a u16 at offset 2 and a u32. Before this patch 6 of its
> 19 checks fail: the bool, u8 and u16 cases report success but store
> nothing. With it all 19 pass. I can send the program if it helps.
> 
> With LLVM=1, defconfig with the four callers enabled links, and
> blk_crypto_fallback_encrypt_endio() calls cmpxchg_emu_u8(). allmodconfig
> builds without warnings except the existing clone3() #warning in
> kernel/fork.c, which CONFIG_WERROR turns into an error. The four
> callers were found by building allmodconfig with
> _Static_assert(sizeof(*ptr) == 4) in arch_cmpxchg(). Not tested on
> hardware or in a full-system emulator.
> 
> checkpatch says 'new' is not used in __arch_cmpxchg32(); the lines that
> use it are outside the diff context.
> 
> Claude Code (Claude Opus 5.5, an AI coding assistant) found the
> callers, and wrote the patch, this changelog and the test, after I
> asked it to fix what Sashiko reported. I reviewed them.
> 
>  arch/hexagon/Kconfig               |  1 +
>  arch/hexagon/include/asm/cmpxchg.h | 35 +++++++++++++++++++++++++++++-
>  2 files changed, 35 insertions(+), 1 deletion(-)

Acked-by: Paul E. McKenney <paulmck@kernel.org>

> diff --git a/arch/hexagon/Kconfig b/arch/hexagon/Kconfig
> index b48491140013..cba28baaa4dd 100644
> --- a/arch/hexagon/Kconfig
> +++ b/arch/hexagon/Kconfig
> @@ -7,6 +7,7 @@ config HEXAGON
>  	select ARCH_32BIT_OFF_T
>  	select ARCH_HAS_DELAY_TIMER
>  	select ARCH_HAS_SYNC_DMA_FOR_DEVICE
> +	select ARCH_NEED_CMPXCHG_1_EMU
>  	select ARCH_NO_PREEMPT
>  	select ARCH_WANT_FRAME_POINTERS
>  	select DMA_GLOBAL_POOL
> diff --git a/arch/hexagon/include/asm/cmpxchg.h b/arch/hexagon/include/asm/cmpxchg.h
> index e6114e713db9..de6ffc7364db 100644
> --- a/arch/hexagon/include/asm/cmpxchg.h
> +++ b/arch/hexagon/include/asm/cmpxchg.h
> @@ -8,6 +8,9 @@
>  #ifndef _ASM_CMPXCHG_H
>  #define _ASM_CMPXCHG_H
>  
> +#include <linux/build_bug.h>
> +#include <linux/types.h>
> +#include <linux/cmpxchg-emu.h>
>  #include <asm-generic/cmpxchg-local.h>
>  
>  /*
> @@ -51,9 +54,12 @@ __arch_xchg(unsigned long x, volatile void *ptr, int size)
>   *  see rt-mutex-design.txt; cmpxchg supposedly checks if *ptr == A and swaps.
>   *  looks just like atomic_cmpxchg on our arch currently with a bunch of
>   *  variable casting.
> + *
> + *  memw_locked loads and stores 32 bits, so this is only right for
> + *  4-byte objects; arch_cmpxchg() below emulates 1 and 2 bytes.
>   */
>  
> -#define arch_cmpxchg(ptr, old, new)				\
> +#define __arch_cmpxchg32(ptr, old, new)				\
>  ({								\
>  	__typeof__(ptr) __ptr = (ptr);				\
>  	__typeof__(*(ptr)) __old = (old);			\
> @@ -74,6 +80,33 @@ __arch_xchg(unsigned long x, volatile void *ptr, int size)
>  	__oldval;						\
>  })
>  
> +#define arch_cmpxchg(ptr, old, new)					\
> +({									\
> +	__typeof__(ptr) _p_ = (ptr);					\
> +	__typeof__(*(ptr)) _o_ = (old);					\
> +	__typeof__(*(ptr)) _n_ = (new);					\
> +	__typeof__(*(ptr)) _prev_;					\
> +									\
> +	switch (sizeof(*(_p_))) {					\
> +	case 1:								\
> +		_prev_ = (__typeof__(*(ptr)))cmpxchg_emu_u8(		\
> +			(volatile u8 *__force)_p_, (uintptr_t)_o_,	\
> +			(uintptr_t)_n_);				\
> +		break;							\
> +	case 2:								\
> +		_prev_ = (__typeof__(*(ptr)))cmpxchg_emu_u16(		\
> +			(volatile u16 *__force)_p_, (unsigned long)_o_,	\
> +			(unsigned long)_n_);				\
> +		break;							\
> +	case 4:								\
> +		_prev_ = __arch_cmpxchg32(_p_, _o_, _n_);		\
> +		break;							\
> +	default:							\
> +		BUILD_BUG();						\
> +	}								\
> +	_prev_;								\
> +})
> +
>  #define arch_cmpxchg_local(ptr, o, n)					\
>  	((__typeof__(*(ptr)))__generic_cmpxchg_local((ptr),		\
>  			(unsigned long)(o), (unsigned long)(n), sizeof(*(ptr))))
> 
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> -- 
> 2.53.0
> 
