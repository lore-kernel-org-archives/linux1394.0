From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Help
Message-ID: <20021029215616.A24230@morpheus>
References: <003601c27fa7$81a782a0$b316fea9@coimbra.linhalivre.net>
Mime-Version: 1.0
In-Reply-To: <003601c27fa7$81a782a0$b316fea9@coimbra.linhalivre.net>; from soares@inf.ufsc.br on Tue, Oct 29, 2002 at 10:01:30PM -0200
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 29 18:57:04 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Leonardo Soares Paulino <soares@inf.ufsc.br>
Cc: firewire <linux1394-devel@lists.sourceforge.net>

* Leonardo Soares Paulino (soares@inf.ufsc.br) wrote:
>     I run the applicattion NetPipe and I obtained results, in average,
> 1000 
> times higher than TCP:
>       TCP:                           1 byte - 5000 times -> 0.000045 sec
>       Synchronous Firewire:  1 byte - 10 times     -> 0.05 sec
>      Does somebody have any ideas about how can I re-implement the
> protocol or optimize the transmission time?

My guess is that TCP is batching the writes into larger (more
efficient) packets, whereas FireWire is sending them individually.

To make a fair comparison, either batch the FireWire writes together,
or disable TCP's Nagle algorithm (setsockop(TCP_NDELAY)).

Regards,
Dan



