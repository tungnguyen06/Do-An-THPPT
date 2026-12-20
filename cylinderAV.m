function [area, volume] = cylinderAV(radius, height)
%CYLINDER compute area and volume of circular cylinder
%   given radius and height
%   use [area, vulume] = cylinderAV(radius, height)
    volume = pi.*radius.^2.*height;
    area = 2.*pi.*radius.^2 + 2.*pi.*radius.*height;
end