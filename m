Message-ID: <3DB45B54.10007@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: Changes to hpsb_send_packet()
References: <m3bs5phxoi.fsf@DK300KRH.bang-olufsen.dk>	<3DB2FC0E.6000104@ict.tuwien.ac.at>	<m3wuobx01v.fsf@localhost.localdomain>	<3DB42E49.8040007@ict.tuwien.ac.at> <m3of9nww5p.fsf@localhost.localdomain>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 12:55:02 2002
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian Hogsberg <hogsberg@users.sourceforge.net>
Cc: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

Kristian Hogsberg wrote:
> Sorry, the indentation is ok, it's just that here and there there's no
> space around binary operators, the braces of an if-statement start on
> a separate line, most of the lines are over 80 chars wide...

OK. That is exactly the same style problem. Different people use=20
different styles, and since many people contribute to that project, the=20
style is not consistent throughout the modules. I have no preference=20
concerning spaces around binary operators; sometimes I put them in,=20
sometimes not (depending on my temper ;-)). I prefer putting braces on=20
the same line as the if (sometimes I do not, if I use the rest of the=20
line for a comment). But I definitely do not care about 80 chars (but=20
Christian T=F6gel, who implemented parts of my patch does...), because I=20
think, there are no programmers, who still program the driver on 80 char=20
terminals. So it is not necessary to split every line, that is slightly=20
longer. The code becomes less readable, if each output of a trace=20
message is split over several lines. I only split lines, if they are=20
very long and/or splitting enhances readablity (as in some boolean=20
expressions in if-statements).

> Hmm... so you handle the entire transaction in userspace -
> interesting.  And you prevent the core stack from sending by returning
> a negative rcode in the highlevel handler?

Yes. That is the way it works.

> Wouldn't it be easier to
> just reuse ohci1394.c and rewrite the rest of the stack in userspace? :-)

Of course. Let's make Linux a mircokernel and implement everything in=20
userspace (then we should even put ohci1394.c to user space) :-).
But there are some applications that require handling asynchronous=20
requests in userspace and generate for instance the data a read returns=20
themselves. We might provide another interface, but we definitely need a=20
feature, that allows generation of responses from userspace.=20
raw1394_async_send is very generic and universal. But you can easily=20
build specialized wrappers around it to generate for example a=20
read-quadlet-response or ...

Manfred




