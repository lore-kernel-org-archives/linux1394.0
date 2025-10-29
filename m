Date: Wed, 29 Oct 2025 02:36:33 -0700
From: Adam Goldman <adamg@pobox.com>
Subject: Re: [PATCH 0/4] firewire: ohci: remove obsolete module-level debug
 parameter
Message-ID: <aQHgIS_mHE2U6P0L@iguana.24-8.net>
References: <20250821003017.186752-1-o-takashi@sakamocchi.jp>
 <aPh7euUDRQFGeMkz@iguana.24-8.net>
 <20251025004629.GC463024@workstation.local>
MIME-Version: 1.0
In-Reply-To: <20251025004629.GC463024@workstation.local>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, Oct 25, 2025 at 09:46:29AM +0900, Takashi Sakamoto wrote:
> In my opinion, using tracepoints means to leave from the message buffer
> for printk once. There are several ways to retrieve the content of ring
> buffer for tracepoints events in userspace, and we have some userspace
> applications to utilize them.
> 
> 1. By debugfs
> 2. By file descriptor returned from perf_event_open(2) system call
> 3. By tracefs
> 4. By printk message buffer
> 5. By BPF
>
> [...]

Hi Takashi,

Thank you for your guidance. It is very helpful.

-- Adam



