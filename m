From: Francois Retief <fgretief@sun.ac.za>
Subject: Re: Dynamic ConfigROM Support
References: <E19N8nD-0007AP-00@sc8-sf-list2.sourceforge.net>
In-Reply-To: <E19N8nD-0007AP-00@sc8-sf-list2.sourceforge.net>
MIME-Version: 1.0
Message-Id: <200306031407.31908.fgretief@sun.ac.za>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun  3 05:08:07 2003
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello All, 

On 02 Jun 2003 18:14:46 -0700, Steve Kinneberg wrote:
>On Mon, 2003-06-02 at 16:36, Ben Collins wrote:
>> On Fri, May 30, 2003 at 01:50:11PM -0700, Steve Kinneberg wrote:
>> > Thanks for your input (and yours Ben).  I agree with Ben that generic
>> > code to handle IEEE 1212 is the best route.  Unfortunately, my work
>> > schedule is being altered such that I won't be able to work on it for a
>> > couple months.  If someone else picks it up before I get to it, then
>> > that's great.  If not, I'll be getting to it eventually.
>> 
>> Interested in some hit-and-miss programming? I can make a branch and
>> then we can start shooting things into when we get a chance, not caring
>> whether it builds, but just to get the ideas and structure in place.
>
>If you have some ideas you want to throw in a branch, go for it.  I
>don't have anything as concrete as even a data structure yet, though. 
>I'll try to keep up with what happens there, but my newly revised
>project schedule doesn't have me really digging into it until the end of
>July.  If anyone spots a bug with the existing eth1394 driver, then I
>can handle that.  It's just that I can't put major development effort
>into IEEE 1212 code at the moment.
>
>From my brief glance at IEEE 1212-2001, there are basically 3 different
>types of entities that I think would be mapped to data structures:
>
>1. The bus information block which contains elements that all 1212 CSR
>based busses (there are busses other than 1394 that use a CSR) must
>implement and a bus dependent section.
>
>2. Directories of which there are a different few varieties.
>
>3. Leafs of which there are also a different few varieties.
>
>I can't really go into any more details because I haven't poured over
>IEEE 1212 that much yet.  It's not a very big document, but there'll be
>a lot to getting the data structures right which I think will be key to
>a usable implementation.
>

I have been following the list for a while and this seems like a good time to 
make a contribution.  I have been playing around with P1212 in the past and 
have some code that can do dynamic config rom functions.  Though it is far 
from finished, I would like to contribute to the hit-and-miss exercise.

The ROM can be implemented as a tree structure.  In the tree there need only 
be 4 elements:   immediate values,  CSR offset values,  leaf entries and 
subdirectories.  (CSR offset values are just a special case of an immediate 
value).  The businfo block and root directory form the base of the tree.  
Each time a driver have made a modification to the tree, a cfrom_generate() 
function can be called that will generate a config rom for the OHCI to use.

I have not looked at locking and other SMP issues with a tree structure yet, 
but I think they should not be to hard to iron out. 

Cheers
  Francois Retief

-- 
Francois Retief
Tel. (021) 808-4472
http://www.esl.ee.sun.ac.za
ESL, Dept. E&E Engineering
Stellenbosch University




