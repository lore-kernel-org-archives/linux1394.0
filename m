From: Dan Christian <Daniel.A.Christian@NASA.gov>
Reply-To: Daniel.A.Christian@NASA.gov
Subject: Re: I want to display the image of two or three cameras at the same time by Coriander.
References: <20030528074117.15350.qmail@web602.mail.yahoo.co.jp>
In-Reply-To: <20030528074117.15350.qmail@web602.mail.yahoo.co.jp>
MIME-Version: 1.0
Message-Id: <200305291525.36951.Daniel.A.Christian@NASA.gov>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May 29 15:27:30 2003
Content-Type: text/plain;
  charset="iso-2022-jp"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: wataru <hirawataru@yahoo.co.jp>, linux1394-devel@lists.sourceforge.net

I don't know of any direct way to have coriander do this.  You can start 
multiple coriander instances and have each one talk to a different 
camera.

The dc1394_multiview example in libdc1394 will display multiple cameras, 
but it isn't nearly as flexible as coriander.  Look at 
libdc1394/examples/dc1394_multiview.c

-Dan

On Wednesday 28 May 2003 00:41, wataru wrote:
> I am a university student in Japan.
> I'm sorry in unskilled English.
>
> I think Coriander is improved.
> Coriander displays the image of one camera.
> I want to display the image of two or three cameras at the same time.
> How should I do?
> Moreover, I want to do the color extraction in which YUV is used
> further. Where how should the program fiddle?
> Will anyone give the idea?
> My best regards.



