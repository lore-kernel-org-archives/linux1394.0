From: "Michael Scholles" <scholles@ipms.fraunhofer.de>
MIME-Version: 1.0
Subject: Re: question about asynchronous transfer
Reply-to: michael.scholles@ipms.fraunhofer.de
Message-ID: <4219F6BD.3724.19D1CEA@localhost>
In-reply-to: <20050221134723.3412.qmail@web17109.mail.tpe.yahoo.com>
References: <42199677.6080407@mpifr-bonn.mpg.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb 21 05:54:41 2005
Content-type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-description: Mail message body
List-Id: <linux1394-devel.lists.sourceforge.net>
To: alexjoyee <alexjoyee@yahoo.com.tw>, linux1394-devel@lists.sourceforge.net

On 21 Feb 2005 at 21:47, alexjoyee wrote:

> Hi All,
>    if a asynchronous device needs to tranfer a packet
> which workload is 512byte and transfer speed is
> 100Mbit/s, so the bus bandwidth require 40.96us. If
> the remaining bus bandwith of a 125us time frame is
> 25us. Is the hos controller will allow the device use
> the 25us bandwith and transfer the remaining data on
> the next frame OR the host will pass the transfer
> authority to next device ??
>
> Thanks
> alex
>
Hello,

1394 does not check if transmission of an asynchronous packet will be finis=
hed
within the current frame. So, given your example, asynchronous transfer will
start 100 =B5s after the Cycle Start and the whole packet will be sent. Next
isoch. cycle is delayed by 15.96=B5s.

Regards,
Michael Scholles
--
+---+---+-+-+-+-+ +---------------------------------------+
|   |   |_|_|_|_| | Michael Scholles / Fraunhofer IPMS    |
|___|___|_|_|_|_| | Division Director "Electronic Systems"|
|   |   |_|_|_|_| | Grenzstrasse 28; 01109 Dresden/Germany|
|___|___|_|_|_|_| | Phone: +49-(0)351-8823-201            |
|  __        __ | | Fax:   +49-(0)351-8823-266            |
| /_   /_   /_  | | michael.scholles@ipms.fraunhofer.de   |
|/    / /  /_/  | | http://www.ipms.fraunhofer.de         |
+-------+-------+ +---------------------------------------+




