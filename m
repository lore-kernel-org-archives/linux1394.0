Subject: Re: oPMR, oPCR, etc...
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <4733EC63A1B1D74A9E5034CC5D2A51F6E5F694@korreo.ikerlan.es>
References: <4733EC63A1B1D74A9E5034CC5D2A51F6E5F694@korreo.ikerlan.es>
Message-Id: <1108053084.31143.51.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 10 12:40:59 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bilbao Josu <JBilbao@ikerlan.es>
Cc: Linux1394 Users <linux1394-user@lists.sourceforge.net>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Thu, 2005-02-10 at 09:33 +0100, Bilbao Josu wrote:
> Hi, 
> Does anyone know which are the steps that it happen when the VLC 
> starts capturing the TS? 

It would help if you actually explain what "the VLC" is? Are you
referring to VideoLan? If so, I had no idea it was supporting 1394-based
mpeg2-ts capture let alone how it is doing it. In that case you are
better off asking the developer of that videolan module.

> I just want to have the knowledge of the proccess involved in the 
> action of connect. I've read something about the increment of the
> point-to-point
> connection counter or something like that...

You want to know what the spec says, what libiec61883's
iec61883_cmp_connect() does, or what some other software's connection
routine does?

> Another question is how could I close the connection, because even if I
> have stopped
> the VLC, if a bus reset occurs, the PC goes down.

Goes down where - to the corner store? Please be as forthcoming and
clear with information if you expect to get responses. 





