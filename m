Subject: Re: rawiso update & documentation
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20021028191151.A22133@morpheus>
References: <20021025233437.A15431@morpheus> <3DBDAF87.6090606@keyww.com>
	<20021028171708.B21887@morpheus> <3DBDC344.2000708@keyww.com> 
	<20021028191151.A22133@morpheus>
Message-Id: <1035855397.7558.55.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 28 17:43:03 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Travis Griggs <tgriggs@keyww.com>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Mon, 2002-10-28 at 19:11, Dan Maas wrote:
> 
> I would prefer not to allow more than one isochronous stream per
> libraw1394 handle. (how would you specify which stream to start or
> stop? - plus it would complicate the kernel implementation)
>
I too vote against multiplexing streams across a single context. 






