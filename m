Subject: Re: cold plugged drives and sbp2 login timeouts
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20031016053359.GA989@codepoet.org>
References: <20031016053359.GA989@codepoet.org>
Message-Id: <1066360493.2922.63.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct 16 20:18:15 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: andersen@codepoet.org
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-10-16 at 01:34, Erik Andersen wrote:

> When I boot up with the raid box powered on, and then modprobe
> ohci1394, the sbp2 layer times out and fails to login to the
[...]
> ieee1394: Host added: ID:BUS[0-00:1023]  GUID[00015600000006bd]
> ieee1394: Node added: ID:BUS[0-01:1023]  GUID[0004da00e0014991]
> sbp2: $Rev$ Ben Collins <bcollins@debian.org>
> ieee1394: Node added: ID:BUS[0-02:1023]  GUID[0004da00e0014aa2]
> ieee1394: Node added: ID:BUS[0-03:1023]  GUID[0004da00e0014c68]
> ieee1394: Node added: ID:BUS[0-04:1023]  GUID[0004da00e0014aa5]
> ieee1394: The root node is not cycle master capable; selecting a new root node and resetting...

I wonder if the reset is interfering. Is this message reproducible in
your failure case?





