Subject: Re: a userspace ioctl dilemna
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20040107222641.GA23648@codepoet.org>
References: <1073511349.8161.21.camel@kino.dennedy.org>
	 <20040107214213.GA22832@codepoet.org>
	 <1073514031.8155.50.camel@kino.dennedy.org>
	 <20040107222641.GA23648@codepoet.org>
Message-Id: <1073520964.8157.102.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan  7 16:17:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: andersen@codepoet.org
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Wed, 2004-01-07 at 17:26, Erik Andersen wrote:

> Umm, nope.  The numeric id for VIDEO1394_TALK_QUEUE_BUFFER is
> constant in both cases.

OK, it working just fine on older kernels (2.4.22) when I just use
size_t in the _IOW macro. It seems something else is wrong with one of
the programs I was debugging this against. Case closed. Thank you for
your advice.





