Subject: Re: Isochronous resource manager interoperability
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20030305235144.A9905@morpheus>
References: <20030305235144.A9905@morpheus>
Message-Id: <1047136227.10451.29.camel@dvd.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Mar  8 07:14:18 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Wed, 2003-03-05 at 23:51, Dan Maas wrote:

> On the other hand, we don't want every application developer to have
> to re-invent the same code for doing resource management. Therefore it
> might be a good idea to make libraw handle this stuff. (I'd prefer
> resource allocation to be the responsibility of libiec61883, which is
> definitely a "policy" library rather than a "mechanism", however it is
> my understanding that even non-61883 applications will need this
> code...).
> 
My vote is for resource allocation in libraw1394 and connection
management in libiec61883. The connection management should make calls
to resource allocation one of its first steps.






