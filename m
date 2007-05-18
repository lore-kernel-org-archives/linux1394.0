Date: Fri, 18 May 2007 08:28:21 -0700
From: Andrew Morton <akpm@linux-foundation.org>
Subject: Re: fw-ohci breaks suspend-to-RAM
Message-Id: <20070518082821.230dd4c5.akpm@linux-foundation.org>
In-Reply-To: <200705181207.45868.marcus@better.se>
References: <200705181207.45868.marcus@better.se>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Marcus Better <marcus@better.se>
Cc: Kristian =?ISO-8859-1?B?SPhnc2Jlcmc=?= <krh@redhat.com>, linux-pm@lists.linux-foundation.org, linux1394-devel@lists.sourceforge.net

On Fri, 18 May 2007 12:07:40 +0200 Marcus Better <marcus@better.se> wrote:

> Hi,
> 
> the fw-ohci driver breaks suspend to RAM on my Thinkpad R60, Intel Core 2 Duo, 
> kernel 2.6.22-rc1 (x86_64, SMP). It does suspend but hangs on resume if the 
> fw-ohci module is loaded. (See also the original report [1]).
> 
> Best regards,
> 
> Marcus
> 
> [1] http://permalink.gmane.org/gmane.linux.power-management.general/5819
> 

(added linux1394-devel to cc)



