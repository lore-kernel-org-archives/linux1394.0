From: t-stop@gmx.de
MIME-Version: 1.0
References: <1083672257.5475.7.camel@spiff>
Subject: RE: Newbie question
Message-ID: <21069.1083681396@www44.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May  4 07:38:04 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

> 2) is it necessary to record at 25/30 fps? Maybe 10fps is enough?
That's my idea too. Nobody needs 30 fps for robot interfacing ;)
10 fps is more than enough. Your robot will never react that fast.

> 3) if your main constrain is weight, an IIDC camera with another small
> CPU board might be lighter than a DV camera. An IIDC camera will also
> let you record at a lower resolution.
An IIDC camera is prbably the best idea.

> 4) how about an USB(2) webcam?
Since we are here on the ieee1394 list I propose to use a firewire IIDC Cam
;) Actually, with firewire you won't have much problems. It's runs stable
for me.

> 5) for the first experiments you could use the DV tape as the record
> media since you process the video offline.
Another good point.

just brainstorimg... :
How about building a small uclinux device that utilizes ieee1394?
There you could save your image as fast as you like. I was thinking about
that and it should be possible since there are some projects like this 
going on --> ipod-linux.org

yours
Matthias


> Damien
> 
> On Tue, 2004-05-04 at 13:49, Cesar wrote:
> > Actually, I will have the camera in an aerial unmanned robot running
> > real time linux. And at least in the beginning we'll work with the video
> > at the ground, once the flight is over. The problem is that I don't have
> > CPU time, since the control algorithm will be running and I can't slow
> > it down much. So I need to get the video from the camera and send it to
> > the HD attached to the same firewire bus consuming the minimum possible
> > cpu time. And the images are huge. In 15 minutes, I will have to record
> > 30 GB of data (I can't compress or anything because of the cpu time
> > problem too).
> > 
> > So I'm looking for a solution. And I thought maybe I could have the HD
> > recording straight from the camera. But I don't even know if it's
> > doable.
> > 
> > Thanks,
> > 
> > Cesar
> > 
> > "The following sentence is true.
> > The preceding sentence is false."
> >                        -- A strange loop
> >  
> > | Cesar Dantas de Castro
> > | e-mails: cdc.cdc@terra.com.br
> > |             cesar@mpc.com.br
> >  
> > 
> > 
> > -----Original Message-----
> > From: linux1394-devel-admin@lists.sourceforge.net
> > [mailto:linux1394-devel-admin@lists.sourceforge.net] On Behalf Of
> > t-stop@gmx.de
> > Sent: terça-feira, 4 de maio de 2004 08:16
> > To: linux1394-devel@lists.sourceforge.net
> > Cc: Cesar
> > Subject: RE: Newbie question
> > 
> > 
> > Hi,
> > 
> > well I don't think dvgrab can send the data back to your device, but 
> > it saves the data straight to a file. Hopefully without any copying
> > action
> > :) What's your project all about? If your are about to write some GPLish
> > code you could just change the dvgrab code for your needs.
> > 
> > Matthias
> > 
> > 
> > >  Thanks for the reply! Can dvgrab send the images straight to the 
> > > firewire HD? Without the computer having to load the info in memory 
> > > and sending it again in the 1394 bus?
> > > 
> > > 
> > > -----Original Message-----
> > > From: t-stop@gmx.de [mailto:t-stop@gmx.de]
> > > Sent: segunda-feira, 3 de maio de 2004 11:11
> > > To: Cesar
> > > Subject: Re: Newbie question
> > > 
> > > 
> > > Hi Cesar,
> > > 
> > > A good point to start is to look at linux1394.org and to search this 
> > > mailing list archive and to look at the source code of libraw1394. 
> > > Furthermore you can take a look at the raw-lib documentation on 
> > > linux1394.org (it's kind of old, but you can ask specific questions 
> > > here on the mailing list). Your project should be pretty easy to code 
> > > :) since there re some proggies like this (e.g. dvgrab).
> > > 
> > > yours
> > > Matthias
> > > 
> > > > Hi!
> > > > 
> > > > I'm new in the mailing list and to 1394 development. So I'm looking
> > > > for pointers and info on how to solve my problem. I hope you can
> > help 
> > > > me!
> > > > 
> > > > I have in a bus a dv camera and a hard disk. What I want to do is to
> > > > record from the camera directly to the HD, but I have to know when 
> > > > each frame comes cause I'll need this timestamp information later.
> > Is 
> > > > this possible? Or to get the time I'll need the computer to process 
> > > > the packets? Where can I find info about how to do it?
> > > > 
> > > > Thanks very much.
> > > > 
> > > > Cesar
> > > > 
> > > > 
> > > > "The following sentence is true.
> > > > The preceding sentence is false."
> > > >                 -- A strange loop
> > > > 
> > > > 
> > 
> > 
> > 
> > -------------------------------------------------------
> > This SF.Net email is sponsored by: Oracle 10g
> > Get certified on the hottest thing ever to hit the market... Oracle 10g.
> > 
> > Take an Oracle 10g class now, and we'll give you the exam FREE. 
> > http://ads.osdn.com/?ad_id=3149&alloc_id=8166&op=click
> > _______________________________________________
> > mailing list linux1394-devel@lists.sourceforge.net
> > https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> > 
> > 
> > 
> > 
> > -------------------------------------------------------
> > This SF.Net email is sponsored by: Oracle 10g
> > Get certified on the hottest thing ever to hit the market... Oracle 10g.
> > Take an Oracle 10g class now, and we'll give you the exam FREE. 
> > http://ads.osdn.com/?ad_id149&alloc_id66&opÌk
> > _______________________________________________
> > mailing list linux1394-devel@lists.sourceforge.net
> > https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> -- 
>   _    Damien Douxchamps
>  ('-   PhD Student / Research Assistant
>  //\   Image Processing Group, Communications Lab, UCL, Belgium
>  V_/_  http://www.tele.ucl.ac.be/MEMBERS/Douxchamps_Damien_e.html
> 




