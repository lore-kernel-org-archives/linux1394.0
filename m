From: Dan Christian <Daniel.A.Christian@NASA.gov>
Reply-To: dchristian@mail.arc.nasa.gov
Subject: Re: Camera Synchronization
References: <Pine.GSO.4.50.0301181103550.29533-100000@blue.cs.yorku.ca>
In-Reply-To: <Pine.GSO.4.50.0301181103550.29533-100000@blue.cs.yorku.ca>
MIME-Version: 1.0
Message-Id: <200301210926.26540.Daniel.A.Christian@NASA.gov>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 21 09:27:05 2003
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Hogue <hogue@cs.yorku.ca>, linux1394-devel@lists.sourceforge.net

On Saturday 18 January 2003 08:11, Andrew Hogue wrote:
> How would you be able to synchronize all of these cameras?

I have some of the Point Grey DragonFlys.  They will automatically sync 
if they are on the same bus.  Since you have multiple cards/PCs, this 
only solves part of the problem.

They will trigger on an external input and they do have spare IO lines.  
In theory, that would let you synchronize across cards, or even PCs.  I 
just don't know how to make an IO line act as trigger output.  Send 
mail to their tech support.  They have been quite helpfull in the past.

One caveat with the DragonFlys.  I wasn't able to adjust the 
gain/shutter enough for outdoor use with a microlens (too much light).  
If you plan on working outdoors, either use a C/CS mount lens with a 
iris, or add neutral density film in front of the microlens.

Another (board style) camera with external trigger is the PixeLink 
camera (www.pixelink.com).  I haven't worked with this one.

-Dan



