From: Erik Andersen <andersen@codepoet.org>
Subject: Re: [PATCH] enable cycle master
Message-ID: <20040402140051.GA32113@codepoet.org>
Reply-To: andersen@codepoet.org
References: <20040401143550.GA12381@codepoet.org> <200404011915.i31JFeP7009511@einhorn.in-berlin.de> <20040402131532.GB27187@codepoet.org>
Mime-Version: 1.0
In-Reply-To: <20040402131532.GB27187@codepoet.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr  2 06:02:03 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Fri Apr 02, 2004 at 06:15:32AM -0700, Erik wrote:
> On Thu Apr 01, 2004 at 09:18:40PM +0200, Stefan Richter wrote:
> > On  1 Apr, Erik Andersen wrote:
> > > I tested your patch using 2.4.x.  I get "doh, someone wants to
> > > mess with state set" messages that I did not see previously...
> > 
> > It is harmless. However I avoided it on my machine by the
> > "if (host->node_id != root_node)" clause. But I tested only with
> > kernel 2.6. I have shortened this expression; see below.
> 
> This patch works much better.

I lied.  In doing further testing, I still get sbp2 login
timeouts on that one card for cold pluged devices.

 -Erik

--
Erik B. Andersen             http://codepoet-consulting.com/
--This message was written using 73% post-consumer electrons--



